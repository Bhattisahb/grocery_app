$lastUpdate = Get-Date
while ($true) {
    $procs = @(Get-Process java -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -match 'gradle' })
    if ($procs.Count -eq 0) {
        Write-Output "==============================================="
        Write-Output "BUILD FINISHED at $(Get-Date)"
        Write-Output "==============================================="
        if (Test-Path 'build\app\outputs\apk\release') {
            Write-Output "APK Output:"
            Get-ChildItem 'build\app\outputs\apk\release\*.apk' -ErrorAction SilentlyContinue | Select Name, @{N='Size_MB';E={[math]::Round($_.Length/1MB,2)}}, LastWriteTime
        } else {
            Write-Output "! APK output folder not found"
        }
        break
    } else {
        $elapsed = (Get-Date) - $lastUpdate
        if ($elapsed.TotalSeconds -gt 60) {
            Write-Output "[$(Get-Date -Format 'HH:mm:ss')] Build still running... ($($procs.Count) Gradle processes)"
            $lastUpdate = Get-Date
        }
    }
    Start-Sleep -Seconds 3
}
