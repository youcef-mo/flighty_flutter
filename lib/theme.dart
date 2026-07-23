import 'package:flutter/material.dart';

import 'data/flight.dart';

/// Colors sampled from the Flighty screens in the reference video.
abstract class FlightyColors {
  static const space = Color(0xFF050A14); // behind the globe
  static const sheetBg = Color(0xFFF2F2F7); // iOS grouped background
  static const card = Colors.white;

  static const timeGreen = Color(0xFF23A03C); // big departure/arrival times
  static const statusGreenBg = Color(0xFFE4F6E8); // "Arrived" banner fill
  static const chipGreen = Color(0xFF2FB44E); // NO ISSUE chip

  static const gateYellowBg = Color(0xFFFFE083);
  static const gateYellowFg = Color(0xFF6B5300);

  static const blue = Color(0xFF0A84FF);
  static const routeLine = Color(0xFF8FC1FF);

  static const barGreen = Color(0xFF34C759);
  static const barLightGreen = Color(0xFF7ED957);
  static const barYellow = Color(0xFFFFD60A);
  static const barOrange = Color(0xFFFF9F0A);
  static const barRed = Color(0xFFFF453A);
  static const barGrey = Color(0xFFD1D1D6);

  static const textPrimary = Color(0xFF111114);
  static const textSecondary = Color(0xFF8A8A8E);

  // Tokens added for the list / friends / passport / menu screens, mirroring
  // the KMP reference's FlightyColors (Theme.kt).
  static const cardBg = Color(0xFFFFFFFF);
  static const divider = Color(0xFFE7E7EB);
  static const chipBg = Color(0xFFE8E8EC);
  static const textDark = Color(0xFF121216);
  static const textGray = Color(0xFF85868C);
  static const greenTime = Color(0xFF13A452);
  static const redTime = Color(0xFFE53B41);

  // Passport gradient cards.
  static const indigoTop = Color(0xFF251A56);
  static const indigoBottom = Color(0xFF2F4BA6);
  static const redCardTop = Color(0xFFB3122F);
  static const redCardBottom = Color(0xFF6E0A1E);
}

/// Flighty's status semantics (green = on time, red = late), matching the KMP
/// reference's FlightStatus extensions.
extension FlightStatusStyle on FlightStatus {
  Color get tint => switch (this) {
        FlightStatus.scheduled => FlightyColors.greenTime,
        FlightStatus.delayed => FlightyColors.redTime,
        FlightStatus.inAir => FlightyColors.blue,
        FlightStatus.landed => FlightyColors.textGray,
      };

  /// Color of the big departure/arrival times.
  Color get timeTint => switch (this) {
        FlightStatus.delayed => FlightyColors.redTime,
        _ => FlightyColors.greenTime,
      };

  String get label => switch (this) {
        FlightStatus.scheduled => 'On Time',
        FlightStatus.delayed => 'Delayed',
        FlightStatus.inAir => 'In Air',
        FlightStatus.landed => 'Landed',
      };
}

abstract class FlightyText {
  static const sheetTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: FlightyColors.textPrimary,
  );

  static const cardTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: FlightyColors.textPrimary,
  );

  static const bigTime = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    letterSpacing: -1,
    color: FlightyColors.timeGreen,
    fontFeatures: [FontFeature.tabularFigures()],
    height: 1.0,
  );

  static const caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: FlightyColors.textSecondary,
  );

  static const overline = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
    color: FlightyColors.textSecondary,
  );
}
