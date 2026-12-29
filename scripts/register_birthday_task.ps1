param(
    [string]$PhpPath = 'C:\xampp\php\php.exe',
    [string]$SendTime = '06:00',
    [string]$TaskName = 'Nkum-B Birthday Notifications'
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $PhpPath -PathType Leaf)) {
    throw "PHP CLI was not found at '$PhpPath'. Pass the full path with -PhpPath."
}

$scriptPath = Join-Path $PSScriptRoot 'send_birthday_notifications.php'
if (-not (Test-Path -LiteralPath $scriptPath -PathType Leaf)) {
    throw "Birthday notification runner was not found at '$scriptPath'."
}

$runAt = [datetime]::ParseExact(
    $SendTime,
    'HH:mm',
    [Globalization.CultureInfo]::InvariantCulture
)
$projectRoot = Split-Path -Parent $PSScriptRoot
$action = New-ScheduledTaskAction `
    -Execute $PhpPath `
    -Argument ('"{0}"' -f $scriptPath) `
    -WorkingDirectory $projectRoot
$trigger = New-ScheduledTaskTrigger -Daily -At $runAt
$principal = New-ScheduledTaskPrincipal `
    -UserId ([Security.Principal.WindowsIdentity]::GetCurrent().Name) `
    -LogonType Interactive `
    -RunLevel Limited
$settings = New-ScheduledTaskSettingsSet `
    -StartWhenAvailable `
    -ExecutionTimeLimit (New-TimeSpan -Minutes 10)

try {
    Register-ScheduledTask `
        -TaskName $TaskName `
        -Action $action `
        -Trigger $trigger `
        -Principal $principal `
        -Settings $settings `
        -Description 'Sends birthday email and SMS to saved parent contacts for active students.' `
        -Force `
        -ErrorAction Stop | Out-Null
} catch {
    throw "Could not register the scheduled task. Run this script in PowerShell with permission to create scheduled tasks. $($_.Exception.Message)"
}

Write-Output "Registered '$TaskName' to run daily at $SendTime."
