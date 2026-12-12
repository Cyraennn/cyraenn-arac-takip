// Geliştiren: cyraenn
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:arac_takip/cyraenn/cyraenn.dart';
import 'package:arac_takip/takip_cubit.dart';
import 'package:arac_takip/takip_ekrani.dart';
import 'package:arac_takip/takip_servisi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Araç Takip',
      debugShowCheckedModeBanner: false,
      theme: cyraennTema(),
      locale: const Locale('tr', 'TR'),
      supportedLocales: const [Locale('tr', 'TR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: BlocProvider(
        // Bağlantı cubit oluşturulurken bir kez açılır, kapanınca kapatılır.
        create: (_) => TrackingCubit(TrackingService())..init(),
        child: const TrackingScreen(),
      ),
    );
  }
}
