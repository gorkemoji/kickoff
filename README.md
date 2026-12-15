# ⚽ Kickoff - Live Football & Match Tracking Mobile App

<p align="center">
  <strong>Live Scores. Lock Screen Live Activities. Deep Football Analytics. Cloud Favorites.</strong>
  <br />
  Canlı skor takibi, kilit ekranı Live Activities, detaylı lig ve takım analizlerini tek bir deneyimde buluşturan modern Flutter uygulaması.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Framework-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-Language-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Firebase-Backend-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" />
  <img src="https://img.shields.io/badge/iOS-Live_Activities-black?style=for-the-badge&logo=apple&logoColor=white" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-8A2BE2?style=for-the-badge" />
</p>

---

## ✨ Kickoff Hakkında (About Kickoff)

**Kickoff**, futbolseverlerin maçları anlık canlı skorlar, detaylı kadrolar, maç olayları, geçmiş (H2H) istatistikler ve iOS kilit ekranı **Live Activities** desteğiyle takip edebilmeleri için tasarlanmış modern bir mobil uygulamadır.

Uygulama; canlı maç takibi, favori takım ve maç yönetimi, lig puan durumları, detaylı oyuncu/takım araması ve haber akışını akıcı bir iOS 18 **Liquid Glass (Cam Efekti)** arayüzü ile sunar.

Canlı futbol verileri **RapidAPI / Livescore API** üzerinden sağlanmakta; kullanıcı oturumu, cihazlar arası favori senkronizasyonu ve bildirimler **Firebase (Auth & Firestore)** altyapısıyla yönetilmektedir.

---

## 🎯 Temel Özellikler (Key Features)

| Özellik | Açıklama |
| --- | --- |
| 🔐 **Kimlik Doğrulama** | E-posta/parola ile kayıt olma, giriş yapma ve parola sıfırlama (Firebase Auth) |
| ⚡ **Canlı Skor Takibi** | Anlık canlı maç durumları, skorlar ve dakika bilgisi |
| 📱 **Live Activities (iOS)** | Kilit ekranında ve Dynamic Island üzerinde anlık canlı skor ve maç olayları takibi |
| 📊 **Maç Detay & Analiz** | Goller, kartlar, oyuncu değişiklikleri, kadrolar (İlk 11, Yedekler, Teknik Direktör) ve topla oynama/şut istatistikleri |
| 📜 **Geçmiş Maçlar (H2H)** | İki takım arasındaki geçmiş karşılaşmalar ve form grafiklerinin (G/B/M) analizi |
| 🏆 **Lig Detayı & Puan Durumu** | Popüler liglerin puan durumları ve haftalık fikstürleri |
| 🔎 **Gelişmiş Arama** | Debounce korumalı takım, lig ve oyuncu araması ile son aramalar geçmişi |
| ⭐️ **Bulut Favoriler (Cloud Sync)** | Favori takım ve maçların Firestore üzerinde saklanıp farklı cihazlarda otomatik senkronize olması |
| 🔔 **Maç Bildirimleri** | Maç başlangıcından 15 dakika önce yerel bildirimler ve bildirim geçmişi |
| 📰 **Haber Akışı** | Takımlara özel son dakika futbol haberleri ve dahili web/paylaşım desteği |

---

## 🏛️ Mimari Şeması ve Gerekçesi (Architecture)

Kickoff, **Feature-First (Özellik Odaklı)** klasörleme yapısı ile **Clean Architecture** (Temiz Mimari) ilkelerini harmanlayan bir mimari kullanır.

### Mimari Şema

```text
lib/
├── main.dart
├── app/
│   ├── common/             # Ortak sabiter, widget'lar ve servisler
│   ├── di/                 # Dependency Injection (Service Locator)
│   └── feature/            # Özellik Bazlı Klasörleme (Feature-First)
│       ├── auth/           # Giriş, Kayıt, Parola Sıfırlama
│       ├── dashboard/      # Ana Ekran & Haberler & Popüler Ligler
│       ├── matches/        # Günlük Maç Listesi & Canlı Maçlar
│       ├── match_detail/   # Maç Detayı, Kadrolar, İstatistikler, H2H
│       ├── league_detail/  # Lig Detayı & Puan Durumu & Fikstür
│       ├── team_detail/    # Takım Detayı & Son/Gelecek Maçlar
│       ├── search/         # Arama (Takım, Oyuncu, Lig) & Arama Geçmişi
│       ├── profile/        # Profil & Favori Takımlar & Favori Maçlar
│       ├── settings/       # Ayarlar & KVKK / Gizlilik Politikası
│       └── splash/         # Başlangıç Ekrani & Önbellek Isınması
└── core/                   # Çekirdek Servisler & Araçlar
    ├── constant/           # Renkler, Tipografi, Spacing
    ├── extension/          # Date, L10n, Padding, Context Extension'ları
    ├── network/            # Dio HTTP Client & Interceptor'lar
    ├── service/            # Auth, Favorite, Notification, LiveActivity
    ├── storage/            # Hive Local Cache & Fixture Reader
    └── util/               # Navigator, SnackBar, Incident Formatter
```

### Katman Sorumlulukları ve Gerekçesi (Layer Responsibilities & Justification)

1. **Presentation Layer (Sunum Katmanı):**
   * View (StatelessWidget), Cubit (State Management) ve UI State nesnelerinden oluşur.
   * UI bileşenleri iş mantığı ve API çağrılarından tamamen soyutlanmıştır.
   * **Gerekçe:** UI bağımsız test edilebilir ve BLoC/Cubit sayesinde reaktif olarak güncellenir.

2. **Domain Layer (İş Mantığı Katmanı):**
   * Entity (Varlıklar) ve UseCase (Kullanım Senaryoları) nesnelerini barındırır.
   * Dış kütüphanelerden (Dio, Hive, Firebase) 100% bağımsızdır.
   * **Gerekçe:** İş kuralları tek bir noktada toplanır, API veya veri kaynağı değişse bile iş mantığı etkilenmez.

3. **Data Layer (Veri Katmanı):**
   * DataSource (Remote, Local, Mock), Model (DTO) ve Repository Impl sınıflarını içerir.
   * **Gerekçe:** Remote API (Dio), Local Cache (Hive) ve Mock JSON (FixtureReader) verilerini tek bir kontrat arkasında birleştirir.

---

## 📦 Paket Seçimleri ve Gerekçeleri (Package Choices & Justifications)

| Paket | Seçim Gerekçesi (Justification) |
| --- | --- |
| **`flutter_bloc` & `equatable`** | Yan etkisiz, öngörülebilir ve reaktif durum yönetimi. Cubit hafifliği sayesinde minimal boilerplate ile state yönetimi sağlar. |
| **`get_it`** | Bağımlılık Enjeksiyonu (Dependency Injection). Sınıfların yaşam döngüsünü yönetir, test edilebilirliği artırır ve sıkı bağımlılıkları çözer. |
| **`dio`** | HTTP istek yönetimi. Header interceptor'ları, RapidAPI kimlik doğrulaması ve hata yönetimi için standart `http` paketine kıyasla esneklik sunar. |
| **`hive_ce` & `hive_flutter`** | Yüksek hızlı yerel NoSQL veritabanı. RapidAPI kota bütçesini korumak için API yanıtlarını TTL (Time-To-Live) süreli önbelleğe alır. |
| **`firebase_core`, `firebase_auth`, `cloud_firestore`** | Kullanıcı oturum yönetimi ve bulut senkronizasyonu. Favori takım ve maçların cihazlar arasında anında senkronize olmasını sağlar. |
| **`live_activities`** | iOS 16.1+ Lock Screen Live Activities ve Dynamic Island entegrasyonu. Canlı maç skorlarının kilit ekranında anlık yayınlanmasını sağlar. |
| **`flutter_local_notifications`** | Cihaz içi yerel bildirimler. Maç başlangıcından 15 dakika önce kullanıcıya zamanlanmış bildirim gönderir. |
| **`liquid_glass_easy`** | iOS 18 cam efekti (Glassmorphic Lens & Segmented Controls) sunan özel UI kütüphanesi. Modern ve premium tasarım dili sağlar. |
| **`phosphoricons_flutter`** | Tutarlı ve yüksek kaliteli ikon seti. |
| **`shimmer`** | Veri yükleme esnasında akıcı ve modern iskelet (skeleton) yükleme göstergesi sunar. |

---

## 💳 RapidAPI Kota Bütçesi ve Mühendislik Kısıtı (Quota Budget & Strategy)

> [!IMPORTANT]
> **En Önemli Mühendislik Kısıtı:**
> RapidAPI Livescore / API-Football **Free Basic Plan** aylık/günlük istek kotası oldukça sınırlıdır.
> - **Kota Limiti:** **500 İstek / Ay**

### 📐 Önbellek ve İstek Yönetimi Stratejisi (Caching & Quota Engineering)

Uygulamanın kota limitini aşmaması ve kesintisiz çalışması için **Çok Katmanlı Akıllı Önbellek (Multi-Tier Dynamic TTL Caching)** ve **İstek Bütçeleme Stratejisi** uygulanmıştır:

```text
[ İstek Tetiği ]
       |
       v
[ Hive Önbellek Kontrolü (TTL Geçerli mi?) ]
   ├── EVET ➔ Önbellekten Oku (0 API İsteği)
   └── HAYIR ➔ RapidAPI'ye Git ➔ Hive'a Yaz (TTL Başlat)
```

#### Önbellek Süreleri (Cache Durations Table)

| Veri | Süre | Not |
| --- | --- | --- |
| **Bugünün maçları, canlı maç varken** | **60 saniye** | Yalnızca ekran açık ve öndeyken yenilenir. |
| **Bugünün maçları, canlı maç yokken** | **10 dakika** | Sıradaki maçın başlama saatine kadar istek atma. |
| **Geçmiş günlerin maçları** | **24 saat** | Sonuçlar artık değişmez. |
| **Gelecek günlerin maçları** | **6 saat** | Saat değişiklikleri için. |
| **Bitmiş maçın olayları, kadrosu, istatistiği** | **7 gün** | Değişmeyen veri. |
| **Canlı maçın olayları ve istatistiği** | **60 saniye** | Yalnızca açık olan sekme yenilenir. |
| **Arama sonuçları** | **1 saat** | Aynı sorgu tekrar istek atmaz. |
| **Puan durumu** | **1 saat** | Lig sıralaması saklanır. |
| **Takım detayı** | **12 saat** | 563 KB'lık cevap; en pahalı istek. |

#### Kota İyileştirmeleri:
1. **Debounced Arama (300 ms):** Arama kutusuna yazılan her harfte istek atılmaz, kullanıcı yazmayı bitirdikten 300 ms sonra tek bir istek atılır.
2. **Kullanıcı Tetikli Yenileme (Pull-to-Refresh):** Yalnızca kullanıcı ekranı aşağı çektiğinde `forceRefresh: true` tetiği çalışır ve önbellek baypas edilerek API'ye gidilir.
3. **App Lifecycle Dinleme:** Uygulama arka plana geçtiğinde (`onPause`) canlı maç zamanlayıcısı durdurulur (`Timer.cancel()`), ön plana geldiğinde (`onResume`) tekrar başlatılır. Böylece arka planda gereksiz API tüketimi yapılmaz.

---

## 📋 Tamamlanmış Maç Durum Kodları Tablosu (Match Status Codes)

RapidAPI / Livescore API'den dönen canlı maç durum kodları (`eps`, `esid`), uygulamanın `StatusHelper` ve `MatchStatus` sınıfları tarafından aşağıdaki tabloya göre işlenir:

| API Durum Kodu (`eps`) | API ID (`esid`) | Uygulama Durum Karşılığı (`MatchStatus`) | Türkçe Açıklama | Gösterim Etiketi |
| --- | --- | --- | --- | --- |
| `1H` / `1'`..`45'` | `1` | `MatchStatus.live` | İlk Yarı | `15'` / `45'` |
| `HT` | `2` | `MatchStatus.live` | Devre Arası | `HT` |
| `2H` / `46'`..`90'` | `3` | `MatchStatus.live` | İkinci Yarı | `65'` / `90'` |
| `ET` / `91'`..`120'` | `4` | `MatchStatus.live` | Uzatma Devresi | `105'` |
| `P` / `PEN` | `5` | `MatchStatus.live` | Penaltı Atışları | `PEN` |
| `FT` / `AP` / `AET` | `6` | `MatchStatus.finished` | Maç Bitti / Tamamlandı | `FT` |
| `NS` / `0` | `0` | `MatchStatus.upcoming` | Başlamadı / Gelecek Maç | `19:45` (Saat) |
| `Postp.` | `7` | `MatchStatus.postponed` | Ertelendi | `Ertelendi` |
| `Canc.` | `8` | `MatchStatus.postponed` | İptal Edildi | `İptal` |
| `AAW` | `9` | `MatchStatus.finished` | Hükmen Galibiyet / Maç Sonu | `Hükmen` |

---

## 🚀 Kurulum Adımları (Getting Started)

### Ön Koşullar

* Flutter SDK (`>=3.22.0`)
* Dart SDK (`>=3.4.0`)
* Xcode (iOS & Live Activities desteği için macOS önerilir)
* Android Studio / VS Code
* Firebase Projesi (`google-services.json` & `GoogleService-Info.plist`)

### Kurulum

1. Depoyu klonlayın:

```bash
git clone https://github.com/gorkemoji/kickoff.git
```

2. Proje dizinine gidin:

```bash
cd kickoff
```

3. Bağımlılıkları yükleyin:

```bash
flutter pub get
```

4. Kök dizinde `.env` dosyasını oluşturun ve API bilgilerinizi girin:

```env
MOCK_MODE=false
API_BASE_URL=https://livescore-api.p.rapidapi.com
API_HOST=livescore-api.p.rapidapi.com
RAPIDAPI_KEY=YOUR_RAPID_API_KEY_HERE
```

5. Uygulamayı çalıştırın:

```bash
flutter run
```

---

## 🧪 Test ve Kod Kalitesi

Statik analiz ve linter kontrolü:

```bash
flutter analyze
```

Birim testleri çalıştırma:

```bash
flutter test
```

---

<p align="center">
  <strong>⚽ Every match tells a story. Track every minute with Kickoff.</strong>
  <br />
  <sub>Built with Flutter & 💚</sub>
</p>
