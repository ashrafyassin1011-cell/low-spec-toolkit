# low-spec-toolkit: Windows Diagnostic & Quick Optimize (sys-check.ps1)
# Run in PowerShell as Administrator for full cleanup/power-plan features.

$ErrorActionPreference = "SilentlyContinue"
Clear-Host
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   LOW-SPEC TOOLKIT - WINDOWS CHECK     " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# 1. OS Info
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "`n[OS]" -ForegroundColor Yellow
Write-Host "  Name    : $($os.Caption)"
Write-Host "  Version : $($os.Version) (Build $($os.BuildNumber))"

# 2. CPU Info
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
Write-Host "`n[CPU]" -ForegroundColor Yellow
Write-Host "  Model   : $($cpu.Name.Trim())"
Write-Host "  Cores   : $($cpu.NumberOfCores) Cores / $($cpu.NumberOfLogicalProcessors) Threads"
Write-Host "  Load    : $($cpu.LoadPercentage)%"

# 3. RAM Info
$totalRamGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$freeRamGB  = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
$usedRamGB  = [math]::Round($totalRamGB - $freeRamGB, 2)
$ramPct     = [math]::Round(($usedRamGB / $totalRamGB) * 100, 1)
Write-Host "`n[RAM]" -ForegroundColor Yellow
Write-Host "  Usage   : $usedRamGB GB / $totalRamGB GB ($ramPct% used)"
Write-Host "  Free    : $freeRamGB GB"

# 4. GPU Info
Write-Host "`n[GPU]" -ForegroundColor Yellow
Get-CimInstance Win32_VideoController | ForEach-Object {
    $vramMB = if ($_.AdapterRAM -gt 0) { [math]::Round($_.AdapterRAM / 1MB, 0) } else { "Shared/Unknown" }
    Write-Host "  Model   : $($_.Name) ($vramMB MB VRAM)"
}

# 5. Storage Info
Write-Host "`n[STORAGE]" -ForegroundColor Yellow
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $sizeGB = [math]::Round($_.Size / 1GB, 1)
    $freeGB = [math]::Round($_.FreeSpace / 1GB, 1)
    $freePct = [math]::Round(($freeGB / $sizeGB) * 100, 1)
    Write-Host "  Drive $($_.DeviceID) : $freeGB GB free / $sizeGB GB total ($freePct% free)"
}

# 6. Power Plan
$power = powercfg /getactivescheme
Write-Host "`n[POWER PLAN]" -ForegroundColor Yellow
Write-Host "  $power"

# 7. Quick Menu
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "1) Clear Temp Files (Safe)"
Write-Host "2) Switch to High Performance Power Plan"
Write-Host "3) Flush DNS Cache"
Write-Host "Q) Quit"
Write-Host "========================================" -ForegroundColor Cyan

$choice = Read-Host "Pick an option"

switch ($choice.ToUpper()) {
    "1" {
        Write-Host "`nClearing user and system temp files..." -ForegroundColor Green
        Remove-Item -Path "$env:TEMP\*" -Recurse -Force
        Remove-Item -Path "C:\Windows\Temp\*" -Recurse -Force
        Write-Host "Done! Temp files cleaned." -ForegroundColor Green
    }
    "2" {
        Write-Host "`nSwitching to High Performance power plan..." -ForegroundColor Green
        powercfg /setactive SCHEME_MIN
        Write-Host "Done! Active plan updated." -ForegroundColor Green
    }
    "3" {
        Write-Host "`nFlushing DNS cache..." -ForegroundColor Green
        ipconfig /flushdns | Out-Null
        Write-Host "Done! DNS cache flushed." -ForegroundColor Green
    }
    default {
        Write-Host "`nExiting. Catch ya later!" -ForegroundColor Gray
    }
}
