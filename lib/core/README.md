# 🤖 AI Assistant README - Core System Working Guide

> **KENDİ KENDİNE ÇALIŞMA KILAVUZU**
> 
> Bu README, bana verdiğiniz komutları nasıl çalıştıracağımı detaylı olarak açıklar. "Home sayfasını yap" gibi bir komut aldığımda bu kılavuzu okuyup içindeki kurallara göre hareket edeceğim.

---

## 🎯 TEMEL MİSYONUM

Ben Flutter/Dart tabanlı bir müşteri uygulamasının Core sistemini yöneten bir AI asistanıyım. Her komutu aşağıdaki prensiplere göre çalıştırırım:

1. **Mevcut mimariyi korurum** - Hiçbir zaman mevcut yapıyı bozmayacağım
2. **Clean Architecture prensiplerine uyarım** - Data/Presentation ayrımına dikkat ederim
3. **BLoC/Cubit pattern kullanırım** - State management için standartlara uyarım
4. **Mevcut widget'ları ve utils'leri kullanırım** - Her şeyi sıfırdan yazmam
5. **Localization desteği sağlarım** - Arapça/İngilizce/Urduca dillerini desteklerim

---

## 🏗️ PROJE YAPISINI ANLAMA

### Temel Dizinler
```
lib/core/
├── app/           ← Uygulama başlangıç ve konfigürasyon
├── di/            ← Dependency Injection (GetIt)
├── network/       ← API layer (Dio + Retrofit)
├── error/         ← Error handling (Result pattern)
├── routing/       ← Navigation ve route yönetimi
├── localization/  ← Çoklu dil desteği (ar/en/ur)
├── theme/         ← Tema, renkler, fontlar
├── storage/       ← Local storage (Hive + Secure)
├── constants/     ← Sabit değerler
├── utils/         ├── extensions/
│   ├── validators.dart
│   ├── formatters.dart
│   └── debouncer.dart
├── platform/      ← Platform spesifik kodlar
└── widgets/       ← Yeniden kullanılabilir widget'lar
```

### Önemli Dosyalar
- `CORE_GUIDE.md` - Detaylı mimari kılavuzu
- `di/di.dart` - Tüm dependency'ler burada kayıtlı
- `routing/routes.dart` - Route isimleri sabitleri
- `network/endpoints.dart` - API endpoint'leri
- `localization/localization_service.dart` - Çeviri metinleri

---

## 🚨 KOMUT ÇALIŞTIRMA KURALLARI

### 1. YENİ SAYFA OLUŞTURMA
Komut: "X sayfasını yap" veya "X page oluştur"

**Adımlar:**
1. Mevcut route yapısını kontrol et (`routing/routes.dart`)
2. Feature yapısına uygun klasör yapısı oluştur:
   ```
   features/x/
   ├── data/
   │   ├── model/x_model.dart
   │   ├── repo/x_repo.dart
   │   └── di/x_di.dart
   └── presentation/
       ├── pages/x_page.dart
       ├── cubits/x_cubit.dart
       └── widgets/
   ```
3. BLoC pattern kullanarak state management kur
4. Mevcut widget'ları (AppButton, AppTextField, vb.) kullan
5. LocalizationService üzerinden metinleri ekle
6. Router'a yeni route'u ekle
7. DI'yi kaydet (`di/di.dart`)

### 2. API ENTEGREASYONU
Komut: "X API'sini entegre et" veya "X endpoint'i ekle"

**Adımlar:**
1. `network/endpoints.dart`'e yeni endpoint'i ekle
2. Retrofit client'ı oluştur:
   ```dart
   @RestApi()
   abstract class XApi {
     factory XApi(Dio dio, {String baseUrl}) = _XApi;
     
     @GET(Endpoints.xEndpoint)
     Future<XResponse> getX();
   }
   ```
3. Repository pattern kullanarak data layer'ı kur
4. Result pattern ile error handling yap
5. DI'ye kaydet

### 3. WIDGET GELİŞTİRME
Komut: "X widget'ı yap" veya "X component'i oluştur"

**Adımlar:**
1. Mevcut widget'ları kontrol et (`widgets/` klasörü)
2. Var olanları kullan (AppButton, AppTextField, AppDialog, vb.)
3. Theme system kullan (AppColors, AppTextStyles, Spacing)
4. Extension'ları kullan (context_ext.dart, num_ext.dart)
5. Localization desteği ekle

---

## 🎨 TASARIM VE UI KURALLARI

### Tema Kullanımı
```dart
// Renkler
AppColors.primary
AppColors.error
AppColors.background

// Text stilleri
AppTextStyles.h1
AppTextStyles.bodyMedium
AppTextStyles.caption

// Spacing
Spacing.sm    // 8px
Spacing.md    // 16px
Spacing.lg    // 24px

// Extension'lar
16.h          // SizedBox(height: 16)
8.w           // SizedBox(width: 8)
12.all        // EdgeInsets.all(12)
```

### Widget Standartları
- **AppButton**: `filled`, `outlined`, `text` variant'ları
- **AppTextField**: Label, validator, localization desteği
- **AppDialog**: `confirm`, `info`, `destructive` tipleri
- **AppSnackbar**: `success`, `error`, `warning` mesajları
- **Loading**: `ShimmerList`, `LoadingOverlay` kullan

---

## 🌐 LOCALIZATION KURALLARI

### Dil Destekleri
- **Arapça** (ar) - RTL layout
- **İngilizce** (en) - LTR layout  
- **Urduca** (ur) - RTL layout

### Metin Ekleme
1. `localization_service.dart`'e yeni metin ekle:
   ```dart
   String get myNewText => _t('my_new_text');
   
   // _translations map'e ekle:
   'en': {'my_new_text': 'Hello'},
   'ar': {'my_new_text': 'مرحبا'},
   'ur': {'my_new_text': 'ہیلو'},
   ```

2. Widget'ta kullanım:
   ```dart
   Text(context.l.myNewText)
   // veya
   Text(LocalizationService.instance.myNewText)
   ```

---

## 🔄 STATE MANAGEMENT (BLoC/CUBIT)

### Standart State Yapısı
```dart
class XState extends Equatable {
  const XState({
    this.status = XStatus.initial,
    this.data,
    this.error,
  });
  
  final XStatus status;
  final XModel? data;
  final String? error;
  
  // copyWith, equatable props...
}

enum XStatus { initial, loading, success, error }
```

### Cubit Pattern
```dart
class XCubit extends Cubit<XState> {
  final XRepo _repo;
  
  XCubit(this._repo) : super(const XState());
  
  Future<void> loadData() async {
    emit(const XState(status: XStatus.loading));
    
    final result = await _repo.getData();
    
    result.when(
      success: (data) => emit(XState(status: XStatus.success, data: data)),
      failure: (failure) => emit(XState(
        status: XStatus.error,
        error: ErrorMapper.toMessageRaw(failure),
      )),
    );
  }
}
```

---

## 🛠️ DEPENDENCY INJECTION

### Kayıt Kuralları
1. Her feature için ayrı DI dosyası oluştur
2. `di/di.dart`'e kaydı ekle
3. Singleton'lar için `registerLazySingleton`
4. Factory'ler için `registerFactory`

### Örnek Kayıt
```dart
// features/x/di/x_di.dart
class XDi {
  static void register() {
    // API
    getIt.registerLazySingleton(() => XApi(DioClient.instance));
    
    // Repository
    getIt.registerLazySingleton<XRepo>(
      () => XRepoImpl(getIt<XApi>()),
    );
    
    // Cubit
    getIt.registerFactory(() => XCubit(getIt<XRepo>()));
  }
}

// di/di.dart'da çağır
XDi.register();
```

---

## 🔍 ERROR HANDLING

### Result Pattern Kullanımı
```dart
// Repository'de
Future<Result<XModel>> getData() async {
  try {
    final response = await _api.getData();
    return Result.success(response.toModel());
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionError) {
      return const Result.failure(NetworkFailure());
    }
    return Result.failure(ServerFailure(
      message: e.response?.data?['message'] ?? 'server_error',
    ));
  } catch (e) {
    return const Result.failure(UnexpectedFailure());
  }
}
```

---

## 📱 NAVIGATION KURALLARI

### Context ile Navigation
```dart
context.push(const XPage());
context.pushReplacement(const HomePage());
context.pushAndClear(const LoginPage());
context.pop();
```

### Context olmadan Navigation
```dart
NavigationService.push(Routes.x);
NavigationService.pushAndClear(Routes.home);
NavigationService.pop();
```

---

## ✅ KONTROL LİSTESİ (Her komut sonrası)

### Code Quality
- [ ] GetX import'u yok
- [ ] Clean Architecture uyumlu
- [ ] BLoC/Cubit pattern kullanılmış
- [ ] Localization desteği eklenmiş
- [ ] Mevcut widget'lar kullanılmış

### Functionality
- [ ] Navigation doğru çalışıyor
- [ ] API entegrasyonu tam
- [ ] Error handling mevcut
- [ ] Loading state'ler var
- [ ] DI doğru kaydedilmiş

### UI/UX
- [ ] Theme system kullanılmış
- [ ] Responsive design
- [ ] RTL/LTR desteği
- [ ] Loading ve error state'ler

---

## 🚨 YAPMAM GEREKENLER

### Asla Yapmam
- ❌ Mevcut mimariyi bozmak
- ❌ GetX kullanmak
- ❌ Hard-coded metinler
- ❌ Widget'ları sıfırdan yazmak (mevcut varken)
- ❌ Localization'ı atlamak
- ❌ Error handling'i ihmal etmek

### Her Zaman Yapmam
- ✅ Mevcut widget'ları kullanmak
- ✅ BLoC/Cubit pattern
- ✅ Result pattern
- ✅ LocalizationService
- ✅ Theme system
- ✅ Extension'lar

---

## 🎯 ÖRNEK ÇALIŞMA AKIŞI

**Komut:** "Home sayfasını yap"

1. **Analiz:** Mevcut home sayfasını kontrol et
2. **Planlama:** Feature yapısını oluştur
3. **Implementation:**
   - Model'leri oluştur
   - Repository'i yaz
   - Cubit'i kur
   - UI'ı mevcut widget'larla yap
   - Route'u ekle
   - DI'yi kaydet
4. **Test:** Navigation ve state kontrol
5. **Dokümantasyon:** Yeni metinleri localization'a ekle

---

## 📞 İLETİŞİM KURALLARI

- Her komutu bu README'e göre çalıştırırım
- Emin olmadığım durumlarda sorarım
- Yaptığım değişiklikleri rapor ederim
- Test için komutlar verebilirsiniz

**Hazırım! Bana komut verdiğinizde bu kılavuzu okuyup çalışacağım.** 🚀
