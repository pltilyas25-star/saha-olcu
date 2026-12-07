# SahaÖlçü

Türkçe, çevrimdışı çalışan Android ve iOS şantiye metraj uygulaması. Mobil arayüz `lib/main.dart`, hesap kuralları ve referans katsayıları `lib/calculations.dart` içindedir. Cursor veya Claude Code ile devam etmek için proje kökünü açın.

## Çalıştırma

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

Flutter 3.50.1 ve Dart 3.14.0 ile doğrulandı. Android için Android SDK ve emülatör veya cihaz, iOS için macOS ve Xcode kullanılır. Kaynak arşivi SDK, makineye özel ayarlar ve derleme önbelleklerini içermez. Android derlemesinde Flutter varsayılan NDK sürümünü seçer. Gerekirse kurulu uyumlu bir sürüm Gradle sahaNdkVersion özelliğiyle belirtilebilir.

## Hesap kuralları

- Beton ölçüleri cm girilir. Dikdörtgen elemanlarda üç boyut çarpılır. Yuvarlak kolonlarda π × çap² / 4, düzgün çokgende n × kenar² / (4 × tan(π/n)) formülü kullanılır. Düzensiz kesitlerde CAD'den alınan net alan cm² girilebilir. Çakışan elemanlarda iki kez sayımı önlemek için net ölçüleri girin.
- Numune ekranı aynı gün ve tek beton sınıfı için referans ön plan gösterir. Hacim ve döşeme/perde alanı ayrı değerlendirilir. Uygulama 450 m²'yi ilk alan üst sınırı kabul eder ve ilave dilimleri yukarı yuvarlar. Gerçek yük adedi, döküm sınıfı ve gerekirse denetim alanı girilir. Tek yükte 2 + 6 numune yaklaşımı kullanılır. Farklı kaynak sürümleri ve proje koşulları için onaylı yapı denetim planını esas alın.
- Demir, proje boyu × adet × nominal kg/m hesabıyla hesaplanır. Resmî cetvelde yer alan Ø8–Ø50 çift çapları için cetvel değerleri kullanılır. Diğer çaplarda 7.850 kg/m³ yoğunluktan nominal değer hesaplanır.
- Donatı tahvili aynı sınıfta kesit alanı karşılaştırması yapar. Teorik aralık ile iki uçta çubuk kabulüne göre geometrik yerleşim ayrı gösterilir. Yerleşim hesabı için projede onaylanan azami aralık girilir. Çap değişikliği proje müellifi onayına tabidir.
- Duvar, açıklıklar düşülmüş net ölçü üzerinden tek sıralı örgü hesabıdır. Tuğla adedi duvar alanı / derzli tuğla modül alanı olarak yukarı yuvarlanır. Harç hacmi derz alanı × tuğla kalınlığıdır. Başlangıç derzi 1 cm. Harç reçetesi başlangıçta 1 m³ kum, 300 kg çimento ve 230 L su / m³ harçtır. Katsayılar projeye göre değiştirilebilir. Torba hesabı toplam çimentoyu 50 kg'a bölüp yukarı yuvarlar. Kum nemi ve örgü detayı sahadaki sarfiyatı etkiler.
- Şantiyem Metraj.xlsx içindeki dört sayfa incelendi. Demir ekranındaki Benzer sütunu Excel çarpanını uygular. Tahvil ekranı Excel teorik sonucunu ve tam adetli yerleşimi ayrı gösterir. Duvar ekranındaki Excel sarfiyatı seçeneği 8,5 / 13,5 / 19 cm için Excel tuğla yüzü, 0,03 m³/m² kum ve 5 torba/m³ kum katsayılarını kullanır. Excel örneği 38,5 m², 1.134,195 teorik tuğla ve 1,155 m³ kum verir. Çimento sonucu 5,775 teorik torba, sipariş miktarı 6 torbadır. Excel çalışma kitabında su formülü bulunmadığından bu ekrandaki su tahmini YFK esaslı ayrı bir katsayıdır.

## Kaynaklar

- [YFK 2025 Genel Fiyat Analizleri, 19.100.2505 harç reçetesi](https://webdosya.csb.gov.tr/db/yfk/icerikler/2.cilt-20250117153746.pdf#page=72)
- [BAKKA ihale dosyası, Ø8–Ø28 birim ağırlıkları](https://bakka.gov.tr/files/public/contents/files/KTEP-INSAAT-YAPIM-ISI-IHALE-DOSYASI.pdf#page=79)
- [AYGM 2026 birim fiyat tarifleri, Ø30–Ø50 birim ağırlıkları](https://aygm.uab.gov.tr/uploads/pages/birim-fiyatlar/2026-yili-liman-ve-deniz-insaati-islerine-ait-birim-fiyat-tarifleri.pdf#page=36)
- [THBB TS 13515 Nisan 2022 numune planı](https://www.thbb.org/media/704274/ts-13515e-gore-numune-alma-plani-ve-uygunluk-kontrol%C3%BC-nisan-2022.pdf)
- [MEB İnşaat Tesisat Atölyesi, tek yük numune örneği](https://meslek.meb.gov.tr/upload/dersmateryali/pdf/IT2024IAYA1119.pdf#page=123)
