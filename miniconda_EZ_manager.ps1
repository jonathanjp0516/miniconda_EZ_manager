# Conda EZ Manager (Lightweight Environment Tool)

if (-Not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Please run this script as Administrator!"
    Pause; Exit
}

#Search for Conda
$condaPath = $null
$cmd = Get-Command "conda.exe" -ErrorAction SilentlyContinue
if ($cmd) {
    $condaPath = $cmd.Source
} else {
    $commonPaths = @(
        "$env:USERPROFILE\miniconda3\Scripts\conda.exe",
        "$env:USERPROFILE\anaconda3\Scripts\conda.exe",
        "$env:LOCALAPPDATA\miniconda3\Scripts\conda.exe",
        "$env:LOCALAPPDATA\anaconda3\Scripts\conda.exe",
        "C:\ProgramData\miniconda3\Scripts\conda.exe",
        "C:\ProgramData\anaconda3\Scripts\conda.exe",
        "C:\miniconda3\Scripts\conda.exe",
        "C:\anaconda3\Scripts\conda.exe"
    )
    foreach ($p in $commonPaths) {
        if (Test-Path $p) {
            $condaPath = $p
            $condaDir = [System.IO.Path]::GetDirectoryName($p)
            $env:Path = "$condaDir;" + $env:Path
            break
        }
    }
}

if ($null -eq $condaPath) {
    Write-Host "[!] Conda is not installed or not found. Please install Miniconda first." -ForegroundColor Red
    Pause; Exit
}

function Get-CondaEnvs {
    return (conda env list | Where-Object { $_ -match '^\w+' } | ForEach-Object { ($_ -split '\s+')[0] })
}

# Main Menu Loop
while ($true) {
    Clear-Host
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "         Conda EZ Manager v1.0            " -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "1. List Environments"
    Write-Host "2. Create Environment"
    Write-Host "3. Delete Environment"
    Write-Host "4. Rename Environment"
    Write-Host "0. Exit"
    Write-Host "==========================================" -ForegroundColor Cyan
    
    $choice = Read-Host "Select an option (0-4)"

    switch ($choice) {
        "1" {
            Write-Host "`n[Current Environments]" -ForegroundColor Yellow
            conda env list
            Pause
        }
        "2" {
            Write-Host "`n[Create Environment]" -ForegroundColor Yellow
            $envName = Read-Host "Enter new environment name"
            if ([string]::IsNullOrWhiteSpace($envName)) { continue }

            # --- Collision Detection ---
            $existingEnvs = Get-CondaEnvs
            if ($existingEnvs -contains $envName) {
                Write-Host "  -> Error: Environment '$envName' already exists!" -ForegroundColor Red
                Pause; continue
            }
            
            $pyVer = Read-Host "Enter Python version (Default: 3.10)"
            if ([string]::IsNullOrWhiteSpace($pyVer)) { $pyVer = "3.10" }
            
            Write-Host "`nCreating '$envName' with Python $pyVer..." -ForegroundColor Cyan
            conda create -n $envName python=$pyVer -y
            Pause
        }
        "3" {
            Write-Host "`n[Delete Environment]" -ForegroundColor Yellow
            $envArray = Get-CondaEnvs
            
            for ($i = 0; $i -lt $envArray.Count; $i++) {
                Write-Host "$($i + 1). $($envArray[$i])"
            }
            Write-Host "0. Cancel"
            
            $delIndex = Read-Host "Select a number to DELETE"
            if ($delIndex -eq "0" -or [string]::IsNullOrWhiteSpace($delIndex)) { continue }
            
            $targetEnv = $envArray[[int]$delIndex - 1]
            if ($targetEnv -eq "base") {
                Write-Host "  -> Error: Cannot delete 'base' environment!" -ForegroundColor Red
                Pause; continue
            }

            $confirm = Read-Host "Confirm delete '$targetEnv'? (Y/N)"
            if ($confirm -match "^[Yy]$") {
                Write-Host "  -> Deleting... (Administrator rights may be required)" -ForegroundColor DarkGray
                conda env remove -n $targetEnv -y
            }
            Pause
        }
        "4" {
            Write-Host "`n[Rename Environment]" -ForegroundColor Yellow
            $envArray = Get-CondaEnvs
            
            for ($i = 0; $i -lt $envArray.Count; $i++) {
                Write-Host "$($i + 1). $($envArray[$i])"
            }
            Write-Host "0. Cancel"
            
            $renIndex = Read-Host "Select a number to RENAME"
            if ($renIndex -eq "0" -or [string]::IsNullOrWhiteSpace($renIndex)) { continue }
            
            $oldName = $envArray[[int]$renIndex - 1]
            if ($oldName -eq "base") {
                Write-Host "  -> Error: Cannot rename 'base' environment!" -ForegroundColor Red
                Pause; continue
            }

            $newName = Read-Host "Enter NEW name for '$oldName'"
            if ([string]::IsNullOrWhiteSpace($newName)) { continue }
            
            if ($envArray -contains $newName) {
                Write-Host "  -> Error: Target name '$newName' already exists!" -ForegroundColor Red
                Pause; continue
            }

            Write-Host "`nRenaming '$oldName' to '$newName'..." -ForegroundColor Cyan
            conda rename -n $oldName $newName
            Pause
        }
        "0" {
            Write-Host "`nExiting Conda EZ Manager. Have a nice day :3" -ForegroundColor Green
            Start-Sleep -Seconds 1
            Exit
        }
        Default {
            Write-Host "`nInvalid selection. Try again." -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
}