<div align="center">

# 📱 Requiem Portfolio — iOS

**SwiftUI ile geliştirilmiş, MVVM mimarili varlık takip uygulaması**

Hisse, kripto, fon ve emtia varlıklarını tek ekrandan takip et.

<img src="docs/portfolio.png" width="280" alt="Uygulama ekran görüntüsü" />

[![Swift](https://img.shields.io/badge/Swift-5.9+-F05138?logo=swift&logoColor=white)](https://swift.org)
[![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS%2017+-blue?logo=swift&logoColor=white)](https://developer.apple.com/swiftui/)
[![Platform](https://img.shields.io/badge/Platform-iOS%2017+-lightgrey?logo=apple)](https://www.apple.com/ios/)
[![CI](https://github.com/requiemlaw/RequiemPortfolio/actions/workflows/ios-build.yml/badge.svg)](https://github.com/requiemlaw/RequiemPortfolio/actions)

</div>

---

## ✨ Özellikler

- **Portföy Özeti** — Toplam değer, günlük değişim ve yükselen/düşen varlıklar tek bakışta
- **Varlık Listesi** — Hisse, kripto, fon ve emtia tiplerine göre gruplandırılmış liste
- **Arama & Filtreleme** — Sembol veya isim ile anlık arama
- **Varlık Detayı** — Swift Charts ile interaktif fiyat grafiği ve istatistik kartları
- **MVVM Mimarisi** — Temiz katman ayrımı, reactive `@Published` state yönetimi
- **Mock Data Katmanı** — Gerçek zamanlı API entegrasyonuna hazır yapı

## 🏗️ Mimari

```
┌─────────────────────────────────────┐
│            Views (SwiftUI)          │
│  ContentView · PortfolioView        │
│  AssetListView · AssetDetailView    │
└──────────────┬──────────────────────┘
               │ @ObservedObject
┌──────────────▼──────────────────────┐
│      PortfolioViewModel (MVVM)      │
│   filteredAssets · totalValue       │
│   gainers · losers                  │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│         Models + MockData           │
│   Asset · AssetType                 │
│   PortfolioData (8 varlık)          │
└─────────────────────────────────────┘
```

## 🛠️ Teknolojiler

| Katman | Teknoloji |
|---|---|
| Dil | Swift 5.9+ |
| UI Framework | SwiftUI |
| Grafik | Swift Charts |
| Mimari | MVVM |
| State Management | `@Published` / `ObservableObject` |
| Navigasyon | `NavigationStack` + `navigationDestination` |
| Proje Yönetimi | XcodeGen (`project.yml`) |
| CI/CD | GitHub Actions (macOS runner) |

## 🚀 Kurulum

Proje [XcodeGen](https://github.com/yonaskolb/XcodeGen) ile yönetilir — `.xcodeproj` dosyası repoda tutulmaz.

```bash
# XcodeGen kur (bir kez)
brew install xcodegen

# Projeyi üret ve aç
cd RequiemPortfolio
xcodegen
open RequiemPortfolio.xcodeproj
```

Xcode'da `RequiemPortfolio` scheme'ini seçip bir simulator (veya fiziksel cihaz) ile çalıştırın.

> 💡 **İpucu:** Repo'yu clone'ladıktan sonra GitHub Actions otomatik olarak projeyi derler ve simulator screenshot'ı üretir.

## 📂 Klasör Yapısı

```
RequiemPortfolio/
├── project.yml                      # XcodeGen proje tanımı
├── .github/workflows/
│   └── ios-build.yml                # Build + screenshot CI
└── RequiemPortfolio/
    ├── RequiemPortfolioApp.swift    # App entry point
    ├── Models/Asset.swift           # AssetType + Asset modelleri
    ├── ViewModels/
    │   └── PortfolioViewModel.swift # MVVM business logic
    ├── Views/
    │   ├── ContentView.swift        # TabView (Portföy / Varlıklar)
    │   ├── PortfolioView.swift      # Özet + movers
    │   ├── AssetListView.swift      # Gruplu liste + arama
    │   └── AssetDetailView.swift    # Grafik + istatistikler
    ├── MockData/PortfolioData.swift # Örnek veri seti
    └── Assets.xcassets/
```

## 🗺️ Yol Haritası

- [ ] Gerçek zamanlı fiyat verisi için REST API entegrasyonu
- [ ] SwiftData / Core Data ile offline kayıt
- [ ] Fiyat alarmları ve push bildirimleri
- [ ] Widget ve Live Activity desteği
- [ ] Dark mode ve dinamik tema iyileştirmeleri

---

<div align="center">

**Requiem** · Built with ☕ and curiosity

</div>
