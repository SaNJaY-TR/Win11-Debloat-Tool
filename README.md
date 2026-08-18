# Windows 11 Debloat Tool

Windows 11 üzerinde kullanılmayan Microsoft uygulamalarını kolayca kaldırmak için hazırlanmış, PowerShell tabanlı açık kaynaklı bir debloat aracıdır.

## Proje Hakkında

Windows 11 ile birlikte OneDrive, Copilot, Xbox, Clipchamp, Teams ve benzeri birçok uygulama sistemle birlikte gelebilir. Bu uygulamaların tamamı her kullanıcı için gerekli olmayabilir.

**Windows 11 Debloat Tool**, kullanıcının kaldırmak istediği uygulamaları kendisinin seçmesine olanak tanır. Araç yalnızca seçilen uygulamalar üzerinde işlem gerçekleştirir ve kullanıcı onayı olmadan kaldırma işlemine başlamaz.

Projenin amacı Windows'un temel bileşenlerini kaldırmak veya sistemi agresif şekilde değiştirmek değil, kullanılmayan uygulamaların kolay ve kontrollü şekilde temizlenmesini sağlamaktır.

## Desteklenen Uygulamalar

Araç aşağıdaki uygulamaları kaldırabilir:

| Uygulama             |
| -------------------- |
| Microsoft OneDrive   |
| Microsoft Copilot    |
| Microsoft Teams      |
| Xbox                 |
| Clipchamp            |
| Solitaire Collection |
| Phone Link           |
| Bing                 |
| Microsoft News       |
| Dev Home             |
| Microsoft 3D Viewer  |
| Mixed Reality Portal |
| Windows Maps         |
| Windows Alarms       |
| Windows Feedback Hub |
| Microsoft To Do      |
| Microsoft People     |
| Microsoft Journal    |

Sistemde bulunmayan bir uygulama seçildiğinde araç ilgili paketi bulamadığını bildirir.

## Gereksinimler

Aracı kullanabilmek için:

* Windows 11
* PowerShell
* Yönetici yetkileri
* WinGet gerektiren uygulamalar için Windows Package Manager

gereklidir.

## Kurulum

Herhangi bir kurulum gerektirmez.

GitHub repository'sini bilgisayarınıza indirdikten sonra içerisindeki:

```text
Win11-Debloat.ps1
```

dosyasını çalıştırmanız yeterlidir.

Repository'yi GitHub üzerinden **Code > Download ZIP** seçeneğiyle indirebilirsiniz.

ZIP dosyasını indirdikten sonra bir klasöre çıkartın.

Örneğin:

```text
C:\Users\KullanıcıAdı\Downloads\Win11-Debloat
```

klasöründe `Win11-Debloat.ps1` dosyasının bulunduğunu varsayalım.

## Çalıştırma

### 1. PowerShell'i Yönetici Olarak Açın

Başlat menüsünü açın ve:

```text
PowerShell
```

yazın.

**Windows PowerShell** üzerine sağ tıklayın ve **Yönetici olarak çalıştır** seçeneğini seçin.

### 2. Scriptin Bulunduğu Klasöre Gidin

PowerShell üzerinden `cd` komutunu kullanarak scriptin bulunduğu klasöre gidin.

Örneğin:

```powershell
cd "$env:USERPROFILE\Downloads\Win11-Debloat"
```

Dosyayı farklı bir klasöre çıkardıysanız ilgili yolu kullanabilirsiniz.

Bulunduğunuz klasörde dosyanın olup olmadığını kontrol etmek için:

```powershell
dir
```

komutunu çalıştırabilirsiniz.

Listede:

```text
Win11-Debloat.ps1
```

dosyasını görmeniz gerekir.

### 3. Script Çalıştırma İznini Verin

Windows, PowerShell scriptlerinin çalıştırılmasını güvenlik nedeniyle engelleyebilir.

Bu nedenle aşağıdaki komutu çalıştırın:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
```

Bu komut yürütme politikasını kalıcı olarak değiştirmez. Yalnızca açık olan PowerShell oturumu boyunca geçerli olur.

PowerShell penceresini kapattığınızda değişiklik sona erer.

### 4. Scripti Çalıştırın

Son olarak:

```powershell
.\Win11-Debloat.ps1
```

komutunu çalıştırın.

Araç başlatıldığında kaldırılabilir uygulamaların listesini gösterecektir.

## Uygulama Seçimi

Script çalıştırıldığında buna benzer bir menü görüntülenir:

```text
KALDIRILABİLECEK UYGULAMALAR

[1] Microsoft OneDrive
[2] Microsoft Copilot
[3] Microsoft Teams
[4] Xbox
[5] Clipchamp
[6] Solitaire Collection
[7] Phone Link
[8] Bing
[9] Microsoft News
[10] Dev Home
[11] Microsoft 3D Viewer
[12] Mixed Reality Portal
[13] Windows Maps
[14] Windows Alarms
[15] Windows Feedback Hub
[16] Microsoft To Do
[17] Microsoft People
[18] Microsoft Journal

[A] Listedeki tüm uygulamaları kaldır
[Q] Çıkış
```

Tek bir uygulama kaldırmak için ilgili numarayı girin:

```text
1
```

Birden fazla uygulamayı aynı anda kaldırmak için numaraları virgülle ayırın:

```text
1,2,4,5
```

Bu örnekte:

* Microsoft OneDrive
* Microsoft Copilot
* Xbox
* Clipchamp

seçilecektir.

Listedeki tüm desteklenen uygulamaları kaldırmak için:

```text
A
```

girebilirsiniz.

İşlemden çıkmak için:

```text
Q
```

girin.

## Kaldırma Onayı

Uygulamaları seçtikten sonra araç seçiminizi tekrar gösterir.

Örneğin:

```text
SEÇİLEN UYGULAMALAR:

 - Microsoft OneDrive
 - Microsoft Copilot
 - Xbox

Kaldırma işlemine devam edilsin mi? (E/H)
```

Burada:

```text
E
```

girerek işlemi başlatabilir veya:

```text
H
```

girerek işlemi iptal edebilirsiniz.

## Nasıl Çalışır?

Araç, uygulamanın Windows üzerindeki paket türüne göre uygun kaldırma yöntemini kullanır.

WinGet ile yönetilen uygulamalarda:

```powershell
winget uninstall
```

komutu kullanılır.

Microsoft Store/AppX tabanlı uygulamalarda ise PowerShell'in:

```powershell
Get-AppxPackage
```

ve:

```powershell
Remove-AppxPackage
```

komutlarından yararlanılır.

İşlem sırasında bulunan paketler ve kaldırma sonuçları PowerShell ekranında gösterilir.

## Korunan Windows Bileşenleri

Araç özellikle Windows'un temel bileşenlerini hedeflemez.

Aşağıdaki bileşenler debloat işleminin kapsamı dışındadır:

* Microsoft Edge
* Microsoft Edge WebView2
* Microsoft Store
* Windows Security
* Windows Update
* Windows Shell
* Temel Windows sistem bileşenleri

Özellikle Microsoft Edge'in zorla kaldırılması bu projenin amacı değildir. Edge ve WebView2, bazı Windows özellikleri ve uygulamalar tarafından kullanılabildiğinden sistem bileşenlerine gereksiz müdahaleden kaçınılmıştır.

## Açık Kaynak

Projenin kaynak kodu tamamen açıktır.

Scripti çalıştırmadan önce GitHub üzerinden tüm PowerShell kodunu inceleyebilirsiniz. Araç tarafından gerçekleştirilen işlemler kaynak kodunda açıkça görülebilir.

Kaynak kodunu incelemek veya projeye katkıda bulunmak için GitHub repository'sini ziyaret edebilirsiniz.

## Uyarı

Bu araç Windows üzerinde değişiklik yapar. Kaldırma işleminden önce önemli dosyalarınızın yedeğini almanız önerilir.

Kaldırılan uygulamaların bazıları daha sonra Microsoft Store veya ilgili Microsoft servisleri üzerinden yeniden kurulabilir.

Bu proje Microsoft Corporation tarafından geliştirilmemiş veya Microsoft tarafından resmi olarak desteklenmemektedir.

## Lisans

Bu proje açık kaynak olarak geliştirilmiştir.

Lisans koşulları için repository içerisindeki `LICENSE` dosyasını inceleyebilirsiniz.
