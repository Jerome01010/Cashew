# Project-local toolchain. Usage (PowerShell):  . .\scripts\env.ps1
# Flutter 3.19.6 and the pub cache live in .tools\ (gitignored).
# JDK 17 and the Android SDK are shared from E:\robopong\tools (change if yours live elsewhere).
$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
$env:PATH = "$Root\.tools\flutter\bin;$env:PATH"
$env:PUB_CACHE = "$Root\.tools\pub-cache"
$env:JAVA_HOME = "E:\robopong\tools\jdk"
$env:ANDROID_HOME = "E:\robopong\tools\android-sdk"
$env:ANDROID_SDK_ROOT = $env:ANDROID_HOME
