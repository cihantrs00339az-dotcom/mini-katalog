# Mini Katalog Uygulaması

Flutter ve Material Design kullanılarak geliştirilmiş basit ürün katalog, detay ve sepet simülasyonu uygulamasıdır. Ekstra harici paket kullanılmadan yalnızca `material.dart` ve yerel JSON/görsel asset'leri ile hazırlanmıştır.

## Kullanılan Flutter Sürümü

- Flutter 3.x (Dart 3.x)

## Özellikler

- **Ana Sayfa (Katalog):** Arama çubuğu, kategori filtresi, banner görseli ve 2 sütunlu `GridView` ürün kartları.
- **Ürün Detayı:** Route Arguments ile ürün verisi taşıma, teknik özellikler ve sepete ekleme.
- **Sepet Simülasyonu:** Sepete eklenen ürünleri listeleme, ürün çıkarma, toplam tutar hesaplama ve boş sepet ekranı.
- **Asset Yönetimi:** `assets/data/products.json` üzerinden `fromJson` / `toJson` modelleme ve `Image.asset` ile görsel gösterimi.

## Çalıştırma Adımları

1. Depoyu bilgisayarınıza indirin ve proje klasörüne girin:
   ```bash
   cd mini_katalog
   ```
2. Bağımlılıkları hazırlayın:
   ```bash
   flutter pub get
   ```
3. Android Emulator veya bağlı cihazda uygulamayı başlatın:
   ```bash
   flutter run
   ```

## Ekran Görüntüleri

Uygulama ekran görüntüleri `screenshots/` klasöründe yer almaktadır.
