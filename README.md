# Requiem Portfolio — iOS

![App Screenshot](docs/portfolio.png)

Requiem ekosisteminin iOS yüzü: varlıklarını (hisse, kripto, fon, emtia) tek ekrandan takip eden SwiftUI portföy uygulaması.

## Özellikler

- **Portföy özeti**: Toplam değer ve günlük değişim kartı
- **Varlık listesi**: Tipe göre gruplandırılmış liste (Hisse / Kripto / Fon / Emtia), arama ve sıralama
- **Varlık detayı**: Swift Charts ile interaktif fiyat grafiği, istatistik kartları
- **MVVM mimarisi**: `PortfolioViewModel` ile temiz ayrım, `@Published` reactive state
- Mock data katmanı (`PortfolioData`) — gerçek API'ye geçişe hazır yapı

## Teknolojiler

- Swift 5.9+
- SwiftUI (iOS 17+)
- Swift Charts
- MVVM pattern

## Kurulum

Bu proje [XcodeGen](https://github.com/yonaskolb/XcodeGen) ile yönetilir — `.xcodeproj` dosyası repoda tutulmaz.

```bash
# XcodeGen kur (bir kez)
brew install xcodegen

# Projeyi üret ve aç
cd RequiemPortfolio
xcodegen
open RequiemPortfolio.xcodeproj
```

Xcode'da `RequiemPortfolio` scheme'ini seçip bir simulator (veya cihaz) ile çalıştırın.

## Klasör yapısı

```
RequiemPortfolio/
├── project.yml                  # XcodeGen proje tanımı
└── RequiemPortfolio/
    ├── RequiemPortfolioApp.swift
    ├── Models/Asset.swift        # AssetType + Asset modelleri
    ├── ViewModels/               # PortfolioViewModel (MVVM)
    ├── Views/                    # ContentView, Portfolio, List, Detail
    ├── MockData/PortfolioData.swift
    └── Assets.xcassets/
```

## Yol haritası

- [ ] Gerçek zamanlı fiyat verisi için REST API entegrasyonu
- [ ] Core Data / SwiftData ile offline kayıt
- [ ] Push bildirimleri (fiyat alarmları)
- [ ] Widget / Live Activity desteği
