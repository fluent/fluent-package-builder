$ErrorActionPreference = 'Stop'

# Regression test for the duplicate-launch guard in assets/fluentd.bat.
# Options that take a value must be accepted in attached form
# (-cPATH, --config=PATH, --show-plugin-config=KEY) as well as in spaced form,
# like the Linux wrapper (templates/usr/sbin/fluentd.erb) does.
# This test is self-contained: it stubs 'sc' so that the fluentdwinsvc service
# appears to be running, so neither an installed package nor a real service is needed.

$bat = Join-Path $PSScriptRoot 'assets\fluentd.bat'
if (-not (Test-Path $bat)) {
    Write-Host "fluentd.bat not found: ${bat}"
    [Environment]::Exit(1)
}

function Invoke-FluentdBat {
    param([string]$ArgLine)

    $commandLine = "`"${bat}`""
    if ($ArgLine) {
        $commandLine += " ${ArgLine}"
    }
    $startInfo = [Diagnostics.ProcessStartInfo]::new()
    $startInfo.FileName = $env:ComSpec
    # /s makes cmd strip the outer quotes, so the batch path stays quoted even if it contains spaces
    $startInfo.Arguments = "/d /s /c `"${commandLine}`""
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true
    $startInfo.UseShellExecute = $false
    $process = [Diagnostics.Process]::new()
    $process.StartInfo = $startInfo
    [void]$process.Start()
    $stdout = $process.StandardOutput.ReadToEnd()
    $stderr = $process.StandardError.ReadToEnd()
    $process.WaitForExit()
    return @{
        Output   = $stdout + $stderr
        ExitCode = $process.ExitCode
    }
}

$stubDir = Join-Path ([IO.Path]::GetTempPath()) ('fluentd-winsvc-duplicate-check-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $stubDir | Out-Null

$exitCode = 0
try {
    # Stub 'sc' so that 'sc query fluentdwinsvc | findstr RUNNING' succeeds.
    $stubSc = Join-Path $stubDir 'sc.bat'
    [IO.File]::WriteAllText($stubSc, "@echo off`r`necho         STATE              : 4  RUNNING`r`n", [Text.Encoding]::ASCII)
    $env:PATH = "${stubDir};${env:PATH}"

    $duplicateMessage = "Can't start duplicate Fluentd instance"
    $cases = @(
        @{ Name = '-cPATH (attached value)'; ArgLine = '-cC:\some\path\fluent.conf'; ExpectDuplicateError = $false },
        @{ Name = '-c PATH (spaced value)'; ArgLine = '-c C:\some\path\fluent.conf'; ExpectDuplicateError = $false },
        @{ Name = '--config=PATH (attached value)'; ArgLine = '--config=C:\some\path\fluent.conf'; ExpectDuplicateError = $false },
        @{ Name = 'no config option'; ArgLine = ''; ExpectDuplicateError = $true },
        @{ Name = '--show-plugin-config=KEY (attached value)'; ArgLine = '--show-plugin-config=key'; ExpectDuplicateError = $false },
        @{ Name = 'quoted -cPATH with a space'; ArgLine = '"-cC:\some path\fluent.conf"'; ExpectDuplicateError = $false },
        @{ Name = 'quoted --config=PATH with a space'; ArgLine = '"--config=C:\some path\fluent.conf"'; ExpectDuplicateError = $false },
        @{ Name = 'quoted --show-plugin-config=KEY'; ArgLine = '"--show-plugin-config=input:dummy"'; ExpectDuplicateError = $false },
        @{ Name = '-v without a config option'; ArgLine = '-v'; ExpectDuplicateError = $true },
        @{ Name = '-o "C:\some path\fluent.log" without a config option'; ArgLine = '-o "C:\some path\fluent.log"'; ExpectDuplicateError = $true }
    )

    $failures = 0
    foreach ($case in $cases) {
        $result = Invoke-FluentdBat $case.ArgLine
        $duplicateErrorShown = $result.Output.Contains($duplicateMessage)
        $passed = $true
        if ($case.ExpectDuplicateError) {
            if (-not $duplicateErrorShown -or $result.ExitCode -ne 2) { $passed = $false }
        } else {
            if ($duplicateErrorShown -or $result.ExitCode -eq 2) { $passed = $false }
        }
        if ($passed) {
            Write-Host "PASS: $($case.Name) (exit code: $($result.ExitCode))"
        } else {
            $failures++
            Write-Host "FAIL: $($case.Name) (exit code: $($result.ExitCode), duplicate error shown: ${duplicateErrorShown})"
            Write-Host $result.Output
        }
    }

    if ($failures -gt 0) {
        Write-Host "${failures} case(s) failed"
        $exitCode = 1
    } else {
        Write-Host 'All cases passed'
    }
} finally {
    Remove-Item -Recurse -Force $stubDir -ErrorAction SilentlyContinue
}

[Environment]::Exit($exitCode)
