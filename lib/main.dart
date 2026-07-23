import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

import 'shell/flighty_shell.dart';

/// Pass the token at run time so it never lands in the repo:
/// flutter run --dart-define=MAPBOX_TOKEN=pk.xxxxx
const _mapboxToken = String.fromEnvironment('MAPBOX_TOKEN');

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MapboxOptions.setAccessToken(_mapboxToken);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  runApp(const FlightyCloneApp());
}

class FlightyCloneApp extends StatelessWidget {
  const FlightyCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flighty × Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF050A14),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A84FF),
          brightness: Brightness.light,
        ),
        splashFactory: NoSplash.splashFactory,
      ),
      home: const FlightyShell(),
    );
  }
}
