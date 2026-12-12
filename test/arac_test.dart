// cyraenn — araç verisi ayrıştırma testleri.
import 'package:flutter_test/flutter_test.dart';
import 'package:arac_takip/arac.dart';

void main() {
  test('ondalıklı koordinatlar ayrıştırılır', () {
    final a = vehicleFromJson('[{"id":1,"lat":30.37,"lon":30.5}]');
    expect(a.single.id, 1);
    expect(a.single.lat, 30.37);
  });

  test('tam sayı koordinat çökmeden ayrıştırılır', () {
    final a = vehicleFromJson('[{"id":2,"lat":30,"lon":31}]');
    expect(a.single.lat, 30.0);
    expect(a.single.lon, 31.0);
  });
}
