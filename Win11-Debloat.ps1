#requires -RunAsAdministrator

$ErrorActionPreference = "SilentlyContinue"

Clear-Host

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "       Windows 11 Debloat Tool" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Bu araç yalnızca seçtiğiniz uygulamaları kaldırır." -ForegroundColor Yellow
Write-Host "Microsoft Edge, WebView2, Store ve Windows Security korunur." -ForegroundColor Green
Write-Host ""

$principal = New-Object Security.Principal.WindowsPrincipal(
    [Security.Principal.WindowsIdentity]::GetCurrent()
)

if (-not $principal.IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)) {
    Write-Host "PowerShell'i Yönetici olarak çalıştırmalısınız." -ForegroundColor Red
    Pause
    exit
}

$Apps = [ordered]@{
    "1" = @{
        Name = "Microsoft OneDrive"
        Type = "Winget"
        Query = "Microsoft.OneDrive"
    }

    "2" = @{
        Name = "Microsoft Copilot"
        Type = "Appx"
        Query = "*Copilot*"
    }

    "3" = @{
        Name = "Microsoft Teams"
        Type = "Winget"
        Query = "Microsoft.Teams"
    }

    "4" = @{
        Name = "Xbox"
        Type = "Appx"
        Query = "*Xbox*"
    }

    "5" = @{
        Name = "Clipchamp"
        Type = "Appx"
        Query = "*Clipchamp*"
    }

    "6" = @{
        Name = "Solitaire Collection"
        Type = "Appx"
        Query = "*SolitaireCollection*"
    }

    "7" = @{
        Name = "Phone Link"
        Type = "Appx"
        Query = "*YourPhone*"
    }

    "8" = @{
        Name = "Bing"
        Type = "Appx"
        Query = "*Bing*"
    }

    "9" = @{
        Name = "Microsoft News"
        Type = "Appx"
        Query = "*BingNews*"
    }

    "10" = @{
        Name = "Dev Home"
        Type = "Appx"
        Query = "*DevHome*"
    }

    "11" = @{
        Name = "Microsoft 3D Viewer"
        Type = "Appx"
        Query = "*3DViewer*"
    }

    "12" = @{
        Name = "Mixed Reality Portal"
        Type = "Appx"
        Query = "*MixedReality*"
    }

    "13" = @{
        Name = "Windows Maps"
        Type = "Appx"
        Query = "*WindowsMaps*"
    }

    "14" = @{
        Name = "Windows Alarms"
        Type = "Appx"
        Query = "*WindowsAlarms*"
    }

    "15" = @{
        Name = "Windows Feedback Hub"
        Type = "Appx"
        Query = "*WindowsFeedbackHub*"
    }

    "16" = @{
        Name = "Microsoft To Do"
        Type = "Appx"
        Query = "*Todos*"
    }

    "17" = @{
        Name = "Microsoft People"
        Type = "Appx"
        Query = "*People*"
    }

    "18" = @{
        Name = "Microsoft Journal"
        Type = "Appx"
        Query = "*Journal*"
    }
}

Write-Host "KALDIRILABİLECEK UYGULAMALAR" -ForegroundColor White
Write-Host ""

foreach ($key in $Apps.Keys) {
    Write-Host "[$key] $($Apps[$key].Name)"
}

Write-Host ""
Write-Host "[A] Listedeki tüm uygulamaları kaldır"
Write-Host "[Q] Çıkış"
Write-Host ""

$Selection = Read-Host "Seçiminizi girin (örnek: 1,2,5)"

if ($Selection -eq "Q" -or $Selection -eq "q") {
    exit
}

if ($Selection -eq "A" -or $Selection -eq "a") {
    $Selected = $Apps.Keys
}
else {
    $Selected = $Selection -split "," |
        ForEach-Object { $_.Trim() } |
        Where-Object { $Apps.Contains($_) }
}

if (-not $Selected) {
    Write-Host ""
    Write-Host "Geçerli bir seçim yapılmadı." -ForegroundColor Red
    Pause
    exit
}

Write-Host ""
Write-Host "SEÇİLEN UYGULAMALAR:" -ForegroundColor Yellow

foreach ($key in $Selected) {
    Write-Host " - $($Apps[$key].Name)"
}

Write-Host ""
$Confirm = Read-Host "Kaldırma işlemine devam edilsin mi? (E/H)"

if ($Confirm -ne "E" -and $Confirm -ne "e") {
    Write-Host "İşlem iptal edildi." -ForegroundColor Yellow
    Pause
    exit
}

Write-Host ""
Write-Host "Kaldırma işlemi başlatılıyor..." -ForegroundColor Cyan
Write-Host ""

foreach ($key in $Selected) {

    $App = $Apps[$key]

    Write-Host "[$($App.Name)]" -ForegroundColor Cyan

    if ($App.Type -eq "Winget") {

        Write-Host "winget üzerinden kaldırılıyor..."

        winget uninstall `
            --id $App.Query `
            --exact `
            --silent `
            --accept-source-agreements

        if ($LASTEXITCODE -eq 0) {
            Write-Host "Başarıyla kaldırıldı." -ForegroundColor Green
        }
        else {
            Write-Host "Kaldırılamadı veya zaten kaldırılmış." -ForegroundColor Yellow
        }
    }

    elseif ($App.Type -eq "Appx") {

        $Packages = Get-AppxPackage -AllUsers |
            Where-Object { $_.Name -like $App.Query }

        if ($Packages) {

            foreach ($Package in $Packages) {

                Write-Host "Paket: $($Package.Name)"

                try {
                    Remove-AppxPackage `
                        -Package $Package.PackageFullName `
                        -AllUsers

                    Write-Host "Başarıyla kaldırıldı." -ForegroundColor Green
                }
                catch {
                    Write-Host "Kaldırılamadı." -ForegroundColor Red
                }
            }
        }
        else {
            Write-Host "Paket bulunamadı veya zaten kaldırılmış." -ForegroundColor Yellow
        }
    }

    Write-Host ""
}

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "İşlem tamamlandı." -ForegroundColor Green
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Bazı değişikliklerin uygulanması için Windows'u yeniden başlatmanız önerilir."
Write-Host ""

$Restart = Read-Host "Şimdi yeniden başlatılsın mı? (E/H)"

if ($Restart -eq "E" -or $Restart -eq "e") {
    Restart-Computer
}
else {
    Write-Host "Yeniden başlatma daha sonra yapılabilir."
}

Pause
