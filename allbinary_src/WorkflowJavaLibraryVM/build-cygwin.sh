#!/usr/bin/env bash

# Checks, builds and runs the V files the V converter generated. The V files are the Goose converter's output translated
# to V, so a project is one program like Goose: the hand written runtime, the V sources of the dependencies
# (META-INF/v/src of their jars) and this project are copied to one tree and VProgramGenerator writes jprogram.v (one
# module main: class ids, the runtime, every file, method dispatchers, field accessors, and a main that runs the static
# initializer of every class; classes of dependencies Maven does not add are reported). v -check type checks it (an
# undefined name, a type or argument count error fails the project), then v builds it with its bundled tcc and the program
# runs. An exception a static initializer leaves is reported ("V static initializer X__clinit left exception: ...") and
# reset, not fatal (Tier 3, the GNU Awk/C3/Nelua/Daslang/Gravity precedent: microemu Alert, List, DateField, Launcher and
# PushRegistry throw without a device); a compile error, crash, nonzero exit or a missing last line ("V static
# initializers run:") still fails the project.
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# V_EXE in the environment overrides the compiler (v.exe can move); VCACHE the V build cache folder.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "${V_EXE:-$6}")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"
generator="G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/src/main/java/org/allbinary/converter/v/VProgramGenerator.java"
mkdir -p /tmp/allbinary_vcache
export VCACHE="${VCACHE:-$(cygpath -m /tmp/allbinary_vcache)}"

if [ ! -d "$source_dir" ]; then
    echo "No V sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
tree="$object_dir/tree"
mkdir -p "$output_dir/src" "$output_dir/modules/$artifact" "$tree"
cp -R "$source_dir/." "$output_dir/src/"
# The sources again under modules/<artifactId>: all dependency jars are unpacked into one folder, so a class two modules
# have (a platform variant and its No*/Null*/None* stub) is only told apart there
cp -R "$source_dir/." "$output_dir/modules/$artifact/"
cp -R "$runtime_dir/." "$tree/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$tree/"
fi
# A file more dependency modules have: the one of a module that is not a No*/Null*/None* stub, else the one with more
# functions (a superset satisfies code written against the smaller one), as for Goose
if [ -d "$dependency_dir/modules" ]; then
    perl -e '
        use strict;
        my ($modules, $target) = @ARGV;
        my %candidates;
        opendir(my $dir, $modules) or exit 0;
        my @names = sort grep { !/^\./ && -d "$modules/$_" } readdir($dir);
        closedir($dir);
        for my $module (@names) {
            my @stack = ("");
            while (@stack) {
                my $relative = shift @stack;
                my $path = $relative eq "" ? "$modules/$module" : "$modules/$module/$relative";
                if (-d $path) {
                    opendir(my $sub, $path) or next;
                    push @stack, map { $relative eq "" ? $_ : "$relative/$_" } grep { !/^\./ } readdir($sub);
                    closedir($sub);
                } elsif ($relative =~ /\.v$/) {
                    push @{$candidates{$relative}}, $module;
                }
            }
        }
        sub stub { return $_[0] =~ /^(No|Null|None)[A-Z]/ ? 1 : 0; }
        sub members {
            my ($file) = @_;
            open(my $in, "<", $file) or return 0;
            my $count = 0;
            while (my $line = <$in>) { $count++ if $line =~ /^fn /; }
            close($in);
            return $count;
        }
        for my $relative (sort keys %candidates) {
            my @list = @{$candidates{$relative}};
            next if @list < 2;
            my $best = $list[0];
            for my $module (@list[1..$#list]) {
                my ($a, $b) = (stub($best), stub($module));
                if ($a != $b) {
                    $best = $module if $a;
                } elsif (members("$modules/$module/$relative") > members("$modules/$best/$relative")) {
                    $best = $module;
                }
            }
            print "V duplicate file $relative: using $best (of @list)\n";
            system("cp", "$modules/$best/$relative", "$target/$relative");
        }
    ' "$dependency_dir/modules" "$tree"
fi
cp -R "$source_dir/." "$tree/"
echo "V files: $(find "$source_dir" -type f -name '*.v' | wc -l)"

# A deep project folder plus a deep package can pass the Windows 260 character path limit, so the program is made in a
# short temporary copy of the tree
short_tree="$(mktemp -d /tmp/vXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
cp -R "$tree/." "$short_tree/"
cd "$short_tree" || exit 1
generated="$(java "$generator" . jprogram.v -clinits)" || { echo "$generated"; exit 1; }
echo "$generated" | grep -v 'same name interface'
# The classes the program has, so an optional dependency adder adds only classes no file defines
grep -h -o -E "^// j(class|interface) [A-Za-z0-9_]+" -r --include='*.v' . | sed 's/^.* //' | sort -u > "$object_dir/defined.txt"
cp jprogram.v "$object_dir/"

# v -check: parse and type check of the whole program (no C compile). Any error fails the project.
output="$("$compiler" "${compiler_flags[@]}" -check jprogram.v 2>&1)"
status=$?
problems="$(echo "$output" | grep -E '^jprogram\.v:[0-9]+:[0-9]+: error:')"
echo "$output" | grep -A2 -E '^jprogram\.v:[0-9]+:[0-9]+: error:' | head -200
errors="$(echo "$problems" | grep -c -E 'error:')"
if [ "$status" != "0" ] && [ "$errors" = "0" ]; then
    echo "$output" | tail -20
    errors=1
fi
# A class no file of the program defines (an optional dependency of a dependency or a Java library class the runtime
# does not have) or a member the program does not have was stubbed: the project fails, so the dependency is added or the
# converter is fixed
stubbed="$(echo "$generated" | grep -c -E '^V (missing class|unresolved):')"
errors=$((errors + stubbed))
run_status=0
if [ "$status" = "0" ] && [ "$errors" = "0" ]; then
    # The program built with the bundled tcc (a distinctive executable name in the temporary tree) and run: it sets up the
    # runtime and runs the static initializer of every class. V_CC in the environment (off by default) names another C
    # compiler for this build (msvc when the v.exe was rebuilt without its bundled tcc, ownconv b5 2026-12-05)
    exe="allbinary_v_${artifact}_clinits.exe"
    build="$("$compiler" "${compiler_flags[@]}" -cc "${V_CC:-tcc}" -o "$exe" jprogram.v 2>&1)"
    run_status=$?
    if [ "$run_status" = "0" ] && [ -f "$exe" ]; then
        run="$(timeout 120 "./$exe" 2>&1)"
        run_status=$?
        echo "$run" | grep -E '^V static initializer .* left exception' | head -50
        echo "$run" | tail -5
        if [ "$run_status" = "0" ] && ! echo "$run" | grep -q -E '^V static initializers run: [0-9]+'; then
            echo "V run failed: no 'V static initializers run:' line"
            run_status=1
        fi
        [ "$run_status" != "0" ] && echo "V run failed: exit $run_status"
    else
        echo "$build" | grep -v -E '^\s*$' | tail -20
        echo "V build failed: exit $run_status"
        [ "$run_status" = "0" ] && run_status=1
    fi
fi
if [ "$status" = "0" ] && [ "$errors" = "0" ] && [ "$run_status" = "0" ]; then
    echo "V compiled: $artifact"
    exit 0
fi
echo "V errors: $errors (v -check exit $status, build and run exit $run_status)"
echo "V build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
