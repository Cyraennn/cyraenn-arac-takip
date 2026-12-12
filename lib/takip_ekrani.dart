// Değiştiren: cyraenn — Türkçe arayüz, bağlantı durumu, "Hakkında" ve imza.
// Ayrıca ikon yüklenmeden veri gelince oluşan çökme giderildi.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:arac_takip/cyraenn/cyraenn.dart';
import 'package:arac_takip/takip_cubit.dart';

import 'package:arac_takip/arac.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  BitmapDescriptor? _aracIkonu;

  static const CameraPosition _cameraPosition = CameraPosition(
    target: LatLng(30.372882, 30.500178),
    zoom: 17,
  );

  @override
  void initState() {
    super.initState();
    _ikonuYukle();
  }

  Future<void> _ikonuYukle() async {
    final ikon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(50, 50)),
      'assets/car.png',
    );
    if (mounted) setState(() => _aracIkonu = ikon);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(10),
          child: CyraennLogo(boyut: 34),
        ),
        title: const Text('Araç Takip'),
        actions: [
          IconButton(
            tooltip: 'Hakkında',
            icon: const Icon(Icons.info_outline),
            onPressed: () => cyraennHakkindaGoster(
              context,
              uygulamaAdi: 'Araç Takip',
              surum: '1.1.0',
              orijinalAtif: "Mostafa Emara'nın Real Time Vehicle Tracking App "
                  'projesinden türetilmiştir.',
            ),
          ),
        ],
      ),
      body: BlocBuilder<TrackingCubit, TakipDurumu>(
        builder: (context, durum) => Stack(
          children: [
            GoogleMap(
              myLocationButtonEnabled: false,
              mapType: MapType.terrain,
              initialCameraPosition: _cameraPosition,
              markers: _isaretlereDonustur(durum.araclar),
            ),
            Positioned(
              top: 12,
              left: 12,
              right: 12,
              child: _DurumKarti(durum: durum),
            ),
            const Positioned(
              bottom: 8,
              left: 0,
              right: 0,
              child: CyraennImza(),
            ),
          ],
        ),
      ),
    );
  }

  Set<Marker> _isaretlereDonustur(List<Vehicle> araclar) {
    return {
      for (final v in araclar)
        Marker(
          markerId: MarkerId(v.id.toString()),
          // İkon henüz yüklenmediyse varsayılan işaretçi kullanılır.
          icon: _aracIkonu ?? BitmapDescriptor.defaultMarker,
          position: LatLng(v.lat, v.lon),
          infoWindow: InfoWindow(title: 'Araç #${v.id}'),
        ),
    };
  }
}

class _DurumKarti extends StatelessWidget {
  const _DurumKarti({required this.durum});
  final TakipDurumu durum;

  @override
  Widget build(BuildContext context) {
    final (metin, renk, ikon) = switch (durum.baglanti) {
      BaglantiDurumu.baglaniyor => (
          'Sunucuya bağlanılıyor…',
          CyraennRenk.soluk,
          Icons.sync
        ),
      BaglantiDurumu.bagli => (
          '${durum.araclar.length} araç takip ediliyor',
          CyraennRenk.turuncu,
          Icons.directions_car
        ),
      BaglantiDurumu.koptu => (
          'Bağlantı koptu — sunucu adresini kontrol edin',
          Colors.redAccent,
          Icons.portable_wifi_off
        ),
    };
    return Card(
      color: CyraennRenk.yuzey.withValues(alpha: 0.92),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Icon(ikon, color: renk, size: 20),
            const SizedBox(width: 10),
            Expanded(child: Text(metin, style: TextStyle(color: renk))),
          ],
        ),
      ),
    );
  }
}
