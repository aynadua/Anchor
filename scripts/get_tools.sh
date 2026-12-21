#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$(dirname "$0")/../tools"
cd "$(dirname "$0")/../tools"
M=https://repo1.maven.org/maven2
get() { [ -s "$2" ] || curl -fsSL --retry 4 -o "$2" "$M/$1"; }
get org/smali/smali/2.5.2/smali-2.5.2.jar smali.jar
get org/smali/baksmali/2.5.2/baksmali-2.5.2.jar baksmali.jar
get org/smali/dexlib2/2.5.2/dexlib2-2.5.2.jar dexlib2.jar
get org/smali/util/2.5.2/util-2.5.2.jar util.jar
get com/google/guava/guava/27.1-android/guava-27.1-android.jar guava.jar
get com/google/guava/failureaccess/1.0.1/failureaccess-1.0.1.jar failureaccess.jar
get com/beust/jcommander/1.64/jcommander-1.64.jar jcommander.jar
get org/antlr/antlr-runtime/3.5.2/antlr-runtime-3.5.2.jar antlr-runtime.jar
get org/antlr/stringtemplate/3.2.1/stringtemplate-3.2.1.jar stringtemplate.jar
get antlr/antlr/2.7.7/antlr-2.7.7.jar antlr.jar
ls -1 *.jar
