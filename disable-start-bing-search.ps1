# Disable Windows web search (Bing) completely

Write-Host "Disabling Windows web search..."

# --- Policy keys (equivalent to Group Policy) ---
$policyPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search"

if (!(Test-Path $policyPath)) {
    New-Item -Path $policyPath -Force | Out-Null
}

New-ItemProperty -Path $policyPath -Name "DisableWebSearch" -Value 1 -PropertyType DWORD -Force | Out-Null
New-ItemProperty -Path $policyPath -Name "ConnectedSearchUseWeb" -Value 0 -PropertyType DWORD -Force | Out-Null
New-ItemProperty -Path $policyPath -Name "AllowCloudSearch" -Value 0 -PropertyType DWORD -Force | Out-Null

# --- Current user keys ---
$userPolicyPath = "HKCU:\Software\Policies\Microsoft\Windows\Explorer"

if (!(Test-Path $userPolicyPath)) {
    New-Item -Path $userPolicyPath -Force | Out-Null
}

New-ItemProperty -Path $userPolicyPath -Name "DisableSearchBoxSuggestions" -Value 1 -PropertyType DWORD -Force | Out-Null

# --- Bing integration off ---
$searchPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search"

if (!(Test-Path $searchPath)) {
    New-Item -Path $searchPath -Force | Out-Null
}

New-ItemProperty -Path $searchPath -Name "BingSearchEnabled" -Value 0 -PropertyType DWORD -Force | Out-Null
New-ItemProperty -Path $searchPath -Name "CortanaConsent" -Value 0 -PropertyType DWORD -Force | Out-Null

Write-Host "Done. Restarting Explorer..."

# Restart Explorer to apply immediately
Stop-Process -Name explorer -Force
Start-Process explorer

Write-Host "All set. No more Bing garbage 👍"