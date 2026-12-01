# Doğalgaz Takip - iOS (iPhone) uygulaması

DİKKAT: Bu paket DENENMEDİ. Apple, uygulamaları imzasız yüklemeye izin vermez; aşağıdaki iki yoldan biri gerekir.

## Önce bilin
- iPhone'a kurulabilmesi için .ipa dosyasının bir Apple kimliğiyle imzalanması gerekir.
- Ücretsiz Apple kimliği: uygulama 7 gün sonra çalışmayı bırakır, yeniden imzalamanız gerekir (AltStore/Sideloadly ile). Aynı uygulama kimliğiyle yeniden imzalarsanız verileriniz kalır.
- Ücretli Apple Developer hesabı (yılda yaklaşık 99 USD): TestFlight veya App Store ile kalıcı kurulum.
- Kendi kullanımınız için çoğu zaman en kolayı, Safari'den "Ana Ekrana Ekle" ile eklediğiniz sürümdür (ücretsiz, süre sınırı yok).

## 1) IPA'yı derletme (bilgisayara Xcode kurmadan)
1. github.com'da özel (Private) bir depo oluşturun.
2. Bu zip'in içindeki www, ios-simge, package.json, capacitor.config.json, .gitignore dosyalarını ve .github klasörünü yükleyin.
   (.github gizli klasör olduğu için sürüklemede gelmezse: Add file > Create new file, ad kutusuna `.github/workflows/ios.yml` yazıp bu zip'teki içeriği yapıştırın.)
3. Actions sekmesi > "iOS IPA olustur" > Run workflow. 10-15 dakika sonra "dogalgaz-takip-ipa" çıktısını indirin (içinde Dogalgaz-Takip.ipa).

## 2) iPhone'a kurma (ücretsiz yol)
1. Bilgisayarınıza Sideloadly (sideloadly.io) veya AltStore kurun.
2. iPhone'u USB ile bağlayın, IPA'yı Sideloadly'ye sürükleyin, Apple kimliğinizle imzalayıp kurun.
3. iPhone: Ayarlar > Genel > VPN ve Cihaz Yönetimi > Apple kimliğinize güvenin.
4. 7 günde bir Sideloadly ile yeniden imzalayın.

## Verileriniz
- Kayıtlar uygulamanın içinde saklanır. Yedek: profil butonu > Ayarlar > "Verileri kopyala (yedek)".
- Bu sürüm Claude hesabına bağlı değildir; web sayfasıyla veri eşitlemesi olmaz (yedekle taşıyın).
- "Faturayı fotoğraftan oku" bu sürümde görünmez, karekod okuyucu çalışır (internet gerekir).
