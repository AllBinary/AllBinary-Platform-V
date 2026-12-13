#!/usr/bin/env bash

# Own converter and runtime (2026-12): the V files now come from the V converter's own XSL (converter/v),
# not from the Goose output translated as said below, and the runtime class files in workv J2SEForVLibraryVM are
# V source (the Goose route that first made them is retired: planned_language_build/v/retired_goose_route).
# Checks, builds and runs the V files the V converter generated. The V files were once the Goose converter's output translated
# to V, so a project is one program like Goose: the hand written runtime, the V sources of the dependencies
# (META-INF/v/src of their jars) and this project are copied to one tree and VProgramGenerator writes jprogram.v (one
# module main: class ids, the runtime, every file, method dispatchers, field accessors, and a main that runs the static
# initializer of every class; classes of dependencies Maven does not add are reported). v -check type checks it (an
# undefined name, a type or argument count error fails the project), then v builds it with its bundled tcc and the program
# runs. An exception a static initializer leaves is reported ("V static initializer X__clinit left exception: ...") and
# reset, not fatal (Tier 3, the GNU Awk/C3/Nelua/Daslang/Gravity precedent: microemu Alert, List, DateField, Launcher and
# PushRegistry throw without a device); a compile error, V panic, crash, nonzero exit, timeout or a last line that is not
# "V static initializers run: N (K left an exception)" with the generator's N still fails the project.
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
short_tree="$(mktemp -d "$(cygpath -u "${TMPDIR:-/tmp}")/vXXXXXX")" || exit 1
trap 'rm -rf "$short_tree"' EXIT
cp -R "$tree/." "$short_tree/"
cd "$short_tree" || exit 1
# (CR removed: java on Windows ends lines with CR LF and Cygwin bash keeps the CR; pipefail keeps java's exit status)
generated="$(java "$generator" . jprogram.v -clinits | tr -d '\r')" || { echo "$generated"; exit 1; }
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
build_validation_program() {
    if [ -z "${V_SPLIT_CC:-}" ]; then
        "$compiler" "${compiler_flags[@]}" -cc "${V_CC:-tcc}" -o "$exe" jprogram.v
        return
    fi
    # The full source already passed v -check. Keep every initializer and its callees,
    # then let the V frontend exit before starting GCC on the resulting C program.
    local vhome cc
    vhome="$(cygpath -am "$(dirname "$compiler")")"
    cc="$(cygpath -u "$V_SPLIT_CC")"
    java -Xmx700m "G:/mnt/bc/mydev/work/allbinary_src/LLMToolsJavaLibraryM/src/main/java/org/allbinary/llmtools/minispacewars/LinkVDesktopProgram.java" jprogram.v reachable.v || return
    "$compiler" "${compiler_flags[@]}" -o reachable.c reachable.v || return
    "$cc" -std=gnu11 -w -O0 -fwrapv -municode -Wl,--stack=33554432 \
        -DGC_THREADS=1 -DGC_WIN32_THREADS=1 -DGC_BUILTIN_ATOMIC=1 -DGC_NOT_DLL=1 \
        -DALL_INTERIOR_POINTERS=1 -DNO_MSGBOX_ON_ERROR=1 -DCONSOLE_LOG=1 \
        "-I$vhome/thirdparty/libgc/include" reachable.c "$vhome/thirdparty/libgc/gc.c" \
        "$vhome/vlib/builtin/gc_boehm_helpers.c" "$vhome/vlib/builtin/core_windows.c" \
        -lws2_32 -ldbghelp -luser32 -ladvapi32 -lshell32 -lole32 -o "$exe"
}
if [ "$status" = "0" ] && [ "$errors" = "0" ]; then
    # The program built with the bundled tcc (a distinctive executable name in the temporary tree) and run: it sets up the
    # runtime and runs the static initializer of every class. V_CC in the environment (off by default) names another C
    # compiler for this build (msvc when the v.exe was rebuilt without its bundled tcc, ownconv b5 2026-12-05)
    exe="allbinary_v_${artifact}_clinits.exe"
    build="$(build_validation_program 2>&1)"
    run_status=$?
    # V integration s1b: the C build of a program v -check accepted failed now and then inside Maven ("exit 1", no error
    # line; the same jprogram.v built by hand: root rp1 ThickClient, rp3 OpenGLNoneOther2), so a failed C build is shown
    # and tried once more; a second failure fails the module. v -check and the run are never retried.
    if [ "$run_status" != "0" ] || [ ! -f "$exe" ]; then
        echo "V build attempt 1 failed (exit $run_status), trying again:"
        echo "$build" | tr -d '\r' | grep -i -E 'error|fatal|failed|cannot|LNK[0-9]|C[0-9]{4}:' | grep -v -E 'warning:' | head -10
        echo "$build" | tr -d '\r' | grep -v -E '^\s*$' | tail -4
        rm -f "$exe"
        build="$(build_validation_program 2>&1)"
        run_status=$?
    fi
    if [ "$run_status" = "0" ] && [ -f "$exe" ]; then
        # pipefail: the status is the program's (or timeout's 124) when it fails
        run="$(timeout 120 "./$exe" 2>&1 | tr -d '\r')"
        run_status=$?
        # V integration s1 (2026-12-10, C3/Teal check standard): only a Java throwable a static initializer leaves is
        # reported and the run goes on; a V panic, crash, nonzero exit or timeout fails, and so does a run whose LAST line
        # is not exactly "V static initializers run: N (K left an exception)" with the N the generator counted (an
        # initializer that ends the program early, or prints a count line itself, can not pass).
        expected="$(echo "$generated" | grep -E '^V static initializers to run: [0-9]+$' | tail -1)"
        expected="${expected##* }"
        echo "$run" | grep -E '^V static initializer .* left exception' | head -50
        echo "$run" | grep -E '^(V panic|panic)' | head -5
        echo "$run" | grep -v -E '^V static initializer .* left exception' | tail -5
        last="$(echo "$run" | grep -v -E '^\s*$' | tail -1)"
        if [ "$run_status" = "0" ]; then
            if [ -z "$expected" ]; then
                echo "V run failed: the generator printed no 'V static initializers to run:' line"
                run_status=1
            elif ! echo "$last" | grep -q -E "^V static initializers run: $expected \\([0-9]+ left an exception\\)\$"; then
                echo "V run failed: the last line is not 'V static initializers run: $expected (K left an exception)'"
                run_status=1
            fi
        fi
        [ "$run_status" != "0" ] && echo "V run failed: exit $run_status"
    else
        # V integration s1: the error lines first (the tail alone showed only V warnings: root rp1 ThickClient)
        echo "$build" | tr -d '\r' | grep -i -E 'error|fatal|failed|cannot|LNK[0-9]|C[0-9]{4}:' | grep -v -E 'warning:' | head -20
        echo "$build" | tr -d '\r' | grep -v -E '^\s*$' | tail -8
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
