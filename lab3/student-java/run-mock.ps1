# Airline mock (Java) on 127.0.0.1:7700. Leave it running in a separate terminal.
#   .\run-mock.ps1 [--port 7700] [--airlines ../data/airlines.conf]
# Kotlin Toolchain builds it as the mock module, which depends on student-java, so your code must compile.
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\_common.ps1"
$appArgs = @(Join-ListArgs $args)
Push-Location -LiteralPath $PSScriptRoot
try {
    & .\kotlin.bat run "--project-dir=$PSScriptRoot" -m mock `
        --jvm-args=-Xmx3g "--working-dir=$PSScriptRoot" '--' `
        --schedule ../data/schedule.bin --airlines ../data/airlines.conf @appArgs
    exit $LASTEXITCODE
} finally { Pop-Location }
