import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

/// An airline brand: code, display name, and roundel color.
class Airline {
  const Airline({required this.code, required this.name, required this.color});

  final String code;
  final String name;
  final Color color;
}

class Airport {
  const Airport({
    required this.code,
    required this.name,
    required this.city,
    required this.lng,
    required this.lat,
  });

  final String code;
  final String name;
  final String city;
  final double lng;
  final double lat;

  Position get position => Position(lng, lat);
}

enum FlightStatus { scheduled, delayed, inAir, landed }

class DelayBucket {
  const DelayBucket(this.label, this.pct, this.colorKey);
  final String label;
  final int pct;

  /// green | lightGreen | yellow | orange | red | grey
  final String colorKey;
}

/// A single flight. Carries both the compact fields the list rows show and the
/// full set the detail view consumes, so any flight can be tapped into detail.
class Flight {
  const Flight({
    required this.id,
    required this.airline,
    required this.flightNumber,
    required this.status,
    required this.dayLabel,
    required this.dateLabel,
    required this.origin,
    required this.destination,
    required this.departTime,
    required this.arriveTime,
    required this.departGate,
    required this.arriveGate,
    required this.departTerminal,
    required this.arriveTerminal,
    required this.duration,
    required this.distance,
    required this.statusLine,
    required this.subStatusLine,
    required this.aircraft,
    required this.registration,
    required this.aircraftAge,
    required this.delayBuckets,
    required this.onTimePct,
    required this.avgDelay,
    required this.trackedFlights,
    this.late = false,
    this.landingIn,
    this.arrivesNextDay = false,
    this.progress = 0,
  });

  final String id;
  final Airline airline;
  final String flightNumber;
  final FlightStatus status;

  /// Section header the flight belongs to, e.g. "TODAY · SUN, JUL 19".
  final String dayLabel;
  final String dateLabel;
  final Airport origin;
  final Airport destination;
  final String departTime;
  final String arriveTime;
  final String departGate;
  final String arriveGate;
  final String departTerminal;
  final String arriveTerminal;
  final String duration;
  final String distance;
  final String statusLine;
  final String subStatusLine;
  final String aircraft;
  final String registration;
  final String aircraftAge;
  final List<DelayBucket> delayBuckets;
  final String onTimePct;
  final String avgDelay;
  final int trackedFlights;

  /// Running late — big times render red even while in the air (Flighty style).
  final bool late;

  /// "Landing in 2h 31m" fragment, only meaningful when [status] is [inAir].
  final String? landingIn;
  final bool arrivesNextDay;

  /// 0..1, only meaningful when [status] is [inAir].
  final double progress;

  /// KMP-style alias used by the list rows.
  String get number => flightNumber;
  bool get isPast => status == FlightStatus.landed;
  String get routeTitle => '${origin.city} to ${destination.city}';
  String get cityRoute => routeTitle;
  String get routeLabel => '${origin.code} → ${destination.code}';
}

/// A friend and their currently-tracked flight, shown on the Friends tab.
class Friend {
  const Friend({
    required this.name,
    required this.initials,
    required this.color,
    required this.flightLabel,
    required this.route,
    required this.status,
    required this.statusNote,
  });

  final String name;
  final String initials;
  final Color color;
  final String flightLabel;
  final String route;
  final FlightStatus status;
  final String statusNote;
}

/// The signed-in traveler shown in screen headers and the avatar menu.
class Profile {
  const Profile({required this.name, required this.initials});

  final String name;
  final String initials;
}

/// A smart shortcut at the top of the Add Flight sheet (e.g. return flight).
class AddFlightShortcut {
  const AddFlightShortcut({required this.title, required this.subtitle});

  final String title;
  final String subtitle;
}

/// A row in the Add Flight sheet's "Frequently Used" section.
class AddFlightSuggestion {
  const AddFlightSuggestion({
    required this.badgeCode,
    required this.badgeColor,
    required this.name,
    required this.codes,
  });

  final String badgeCode;

  /// Brand color, or null for the neutral airport badge.
  final Color? badgeColor;
  final String name;
  final String codes;
}

/// Aggregate travel stats shown on the Passport tab.
class TravelStats {
  const TravelStats({
    required this.flights,
    required this.longHaul,
    required this.distanceKm,
    required this.aroundWorld,
    required this.flightTime,
    required this.airports,
    required this.airlines,
    required this.monthFlights,
    required this.monthLabel,
  });

  final int flights;
  final int longHaul;
  final int distanceKm;

  /// e.g. "0.7x around the world".
  final String aroundWorld;

  /// e.g. "1d 16h".
  final String flightTime;
  final int airports;
  final int airlines;
  final int monthFlights;
  final String monthLabel;
}
