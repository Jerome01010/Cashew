#!/usr/bin/env bash
# Project-local toolchain. Usage (Git Bash):  source scripts/env.sh
# Flutter 3.19.6 and the pub cache live in .tools/ (gitignored).
# JDK 17 and the Android SDK are shared from E:/robopong/tools (change if yours live elsewhere).
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="$ROOT/.tools/flutter/bin:$PATH"
export PUB_CACHE="$ROOT/.tools/pub-cache"
export JAVA_HOME="E:/robopong/tools/jdk"
export ANDROID_HOME="E:/robopong/tools/android-sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
