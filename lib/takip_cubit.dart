// Değiştiren: cyraenn — bağlantı durumu ve hata yönetimi eklendi.
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:arac_takip/takip_servisi.dart';
import 'package:arac_takip/arac.dart';

enum BaglantiDurumu { baglaniyor, bagli, koptu }

class TakipDurumu {
  const TakipDurumu({this.araclar = const [], required this.baglanti});
  final List<Vehicle> araclar;
  final BaglantiDurumu baglanti;
}

class TrackingCubit extends Cubit<TakipDurumu> {
  TrackingCubit(this._trackingService)
      : super(const TakipDurumu(baglanti: BaglantiDurumu.baglaniyor));

  final TrackingService _trackingService;
  StreamSubscription<List<Vehicle>>? _abonelik;

  void init() {
    _abonelik = _trackingService.startTracking().listen(
      (araclar) =>
          emit(TakipDurumu(araclar: araclar, baglanti: BaglantiDurumu.bagli)),
      onError: (_) => emit(TakipDurumu(
          araclar: state.araclar, baglanti: BaglantiDurumu.koptu)),
      onDone: () => emit(TakipDurumu(
          araclar: state.araclar, baglanti: BaglantiDurumu.koptu)),
    );
  }

  @override
  Future<void> close() async {
    await _abonelik?.cancel();
    await _trackingService.stopTracking();
    return super.close();
  }
}
