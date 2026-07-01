while ((Get-CimInstance Win32_Process | Where-Object { $_.Name -eq "java.exe" -and ($_.CommandLine -like "*gradle*" -or $_.CommandLine -like "*GradleDaemon*") }).Count -gt 0) {
    Write-Output "waiting for build to finish"
    Start-Sleep -Seconds 5
}
Write-Output "build monitor done"
if (Test-Path "build\app\outputs\apk\release") {
    Get-ChildItem "build\app\outputs\apk\release" | Select Name, Length, LastWriteTime
} else {
    Write-Output "APK output folder still not found after build ended."
}
