# Araç Takip

**Geliştiren: cyraenn**

WebSocket üzerinden gelen araç konumlarını Google Haritalar'da gerçek zamanlı gösteren Flutter uygulaması.

## Özellikler
- Sunucudan gelen araç konumlarının haritada canlı gösterimi (BLoC / Cubit)
- Bağlantı durumu kartı: bağlanılıyor / N araç takip ediliyor / bağlantı koptu
- Türkçe arayüz, koyu + turuncu cyraenn teması

## Kurulum
1. Google Maps anahtarını `android/local.properties` dosyasına ekleyin (git'e girmez):
   ```
   MAPS_API_KEY=anahtarınız
   ```
2. Sunucu adresini derlerken verin (varsayılan, emülatör için `ws://10.0.2.2:8080/fakeTracking`):
   ```
   flutter run --dart-define=SUNUCU_ADRESI=ws://192.168.1.20:8080/fakeTracking
   ```
3. Sunucu her mesajda şu biçimde bir liste göndermelidir:
   ```json
   [{"id": 1, "lat": 38.42, "lon": 27.14}]
   ```

## Testler
```
flutter test
```

## Atıf
Bu proje, Mostafa Emara'nın *Real Time Vehicle Tracking App* projesinden ([github.com/mostafaemara](https://github.com/mostafaemara)) türetilmiştir.
