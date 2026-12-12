// Değiştiren: cyraenn
import 'dart:convert';

List<Vehicle> vehicleFromJson(String str) =>
    List<Vehicle>.from(json.decode(str).map((x) => Vehicle.fromMap(x)));

class Vehicle {
  final double lat;
  final double lon;
  final int id;
  Vehicle({required this.lat, required this.lon, required this.id});

  factory Vehicle.fromMap(Map<String, dynamic> map) {
    // TODO(cyraenn): Sunucu "lat": 30 gibi tam sayı gönderirse `as double`
    // çöker. Bu ayrıştırmayı sağlamlaştır (bkz. sohbetteki açıklama).
    return Vehicle(
      lat: map['lat'] as double,
      lon: map['lon'] as double,
      id: map['id'],
    );
  }

  factory Vehicle.fromJson(String source) =>
      Vehicle.fromMap(json.decode(source) as Map<String, dynamic>);
}
