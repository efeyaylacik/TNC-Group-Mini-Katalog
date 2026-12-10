# 2TNC Group — Mini Katalog

2TNC Group proje çalışması olarak Flutter 3.50.2 ve Dart 3.14.2 ile hazırlanmış eğitim amaçlı teknoloji kataloğu. Uygulamada 18 ürün, ürün arama, ürün detayları ve oturum boyunca bellekte tutulan örnek sepet bulunur. Fiyatlar Türk lirası cinsinden demo değerleridir. Satın alma düğmesi ödeme almaz, sipariş akışını simüle eder.

## Özellikler

- Ana sayfa ve öne çıkan ürünler
- Ürün arama ve kart tabanlı katalog
- JSON verisi için `fromJson` ve `toJson` dönüşümleri
- Ürün detayına Navigator ile geçiş
- Adet ve toplam tutar güncellenen örnek sepet
- Satın alma onayı ve sepeti temizleyen demo akışı
- Görseller ve ürün verileri uygulama içine eklenmiştir, katalog çevrimdışı açılır

## Çalıştırma

Flutter SDK ve Android SDK kurulu bir terminalde proje klasöründen:

```sh
flutter pub get
flutter devices
flutter run
```

APK oluşturmak için:

```sh
flutter build apk --debug
```

APK `build/app/outputs/flutter-apk/app-debug.apk` konumuna yazılır.

Hazır Android deneme APK'sı için [GitHub Releases v1.0.0](https://github.com/efeyaylacik/TNC-Group-Mini-Katalog/releases/tag/v1.0.0) sayfasından `app-debug.apk` dosyasını indirebilirsiniz.

## Ekran görüntüleri

- Ana sayfa: `screenshots/son-test-ana-sayfa.png`
- Ürün listesi: `screenshots/son-test-katalog.png`
- Ürün detayı: `screenshots/son-test-urun-detayi.png`
- Sepet: `screenshots/son-test-sepet.png`
- Satın alma onayı: `screenshots/son-test-satin-al-onay.png`

## Sürüm

- Flutter 3.50.2
- Dart 3.14.2
- Ek Flutter paketi kullanılmamıştır.
