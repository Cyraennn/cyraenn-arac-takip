// Değiştiren: cyraenn — sunucu adresi koddan çıkarıldı (--dart-define).
import 'package:arac_takip/arac.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class TrackingService {
  /// Sunucu adresi derleme sırasında verilir:
  ///   flutter run --dart-define=SUNUCU_ADRESI=ws://192.168.1.20:8080/fakeTracking
  /// Varsayılan 10.0.2.2 = Android emülatöründen bilgisayarın localhost'u.
  static const String sunucuAdresi = String.fromEnvironment(
    'SUNUCU_ADRESI',
    defaultValue: 'ws://10.0.2.2:8080/fakeTracking',
  );

  WebSocketChannel? _channel;

  Stream<List<Vehicle>> startTracking() {
    _channel = WebSocketChannel.connect(Uri.parse(sunucuAdresi));
    return _channel!.stream.map((event) => vehicleFromJson(event as String));
  }

  Future<void> stopTracking() async => _channel?.sink.close();
}
