import 'package:flutter/material.dart';

import 'flight.dart';

/// Airline brands used across the mock data.
abstract class Airlines {
  static const airCanada =
      Airline(code: 'AC', name: 'Air Canada', color: Color(0xFFE01F2D));
  static const flair =
      Airline(code: 'F8', name: 'Flair', color: Color(0xFF2B2B2B));
  static const westJet =
      Airline(code: 'WS', name: 'WestJet', color: Color(0xFF00A3A1));
}

/// Airports used across the mock data.
abstract class Airports {
  static const yyz = Airport(
    code: 'YYZ',
    name: 'Lester B. Pearson Intl.',
    city: 'Toronto',
    lng: -79.6306,
    lat: 43.6772,
  );
  static const yvr = Airport(
    code: 'YVR',
    name: 'Vancouver Intl.',
    city: 'Vancouver',
    lng: -123.1815,
    lat: 49.1967,
  );
  static const lhr = Airport(
    code: 'LHR',
    name: 'Heathrow',
    city: 'London',
    lng: -0.4543,
    lat: 51.4700,
  );
  static const yow = Airport(
    code: 'YOW',
    name: 'Macdonald–Cartier Intl.',
    city: 'Ottawa',
    lng: -75.6692,
    lat: 45.3225,
  );
}

/// Build the seven-row delay histogram from a forecast's share percentages.
List<DelayBucket> _buckets({
  required int early,
  required int onTime,
  required int late15,
  required int late30,
  required int late45,
  required int canceled,
  required int diverted,
}) =>
    [
      DelayBucket('Early', early, 'green'),
      DelayBucket('On Time', onTime, 'lightGreen'),
      DelayBucket('15m late', late15, 'yellow'),
      DelayBucket('30m late', late30, 'orange'),
      DelayBucket('45m+ late', late45, 'red'),
      DelayBucket('Canceled', canceled, 'grey'),
      DelayBucket('Diverted', diverted, 'grey'),
    ];

/// Static mock data mirroring the reference demo: an Air Canada traveler on
/// "Sun, 19 Jul" with AC 856 to London in the air and running a few minutes late.
abstract class MockFlights {
  static const live = Flight(
    id: 'ac856',
    airline: Airlines.airCanada,
    flightNumber: 'AC 856',
    status: FlightStatus.inAir,
    dayLabel: 'LIVE',
    dateLabel: 'SUN, 19 JUL',
    origin: Airports.yyz,
    destination: Airports.lhr,
    departTime: '8:47 PM',
    arriveTime: '8:43 AM',
    arrivesNextDay: true,
    late: true,
    progress: 0.62,
    landingIn: '2h 31m',
    departGate: 'E75',
    arriveGate: '—',
    departTerminal: 'Terminal 1',
    arriveTerminal: 'Terminal 2',
    duration: '6h 47m',
    distance: '5,711 km',
    statusLine: 'Landing in 2h 31m',
    subStatusLine: '9min Late · Arriving 8:43 AM the next day',
    aircraft: 'Boeing 787-9',
    registration: 'C-FVND',
    aircraftAge: 'First flight Mar 2016 · 10 years old',
    onTimePct: '38%',
    avgDelay: '12m',
    trackedFlights: 33,
    delayBuckets: _liveBuckets,
  );

  static const _liveBuckets = [
    DelayBucket('Early', 45, 'green'),
    DelayBucket('On Time', 38, 'lightGreen'),
    DelayBucket('15m late', 9, 'yellow'),
    DelayBucket('30m late', 4, 'orange'),
    DelayBucket('45m+ late', 4, 'red'),
    DelayBucket('Canceled', 0, 'grey'),
    DelayBucket('Diverted', 0, 'grey'),
  ];

  static final List<Flight> all = [
    live,
    Flight(
      id: 'f8501',
      airline: Airlines.flair,
      flightNumber: 'F8 501',
      status: FlightStatus.delayed,
      late: true,
      dayLabel: 'TOMORROW · MON, JUL 20',
      dateLabel: 'MON, 20 JUL',
      origin: Airports.yyz,
      destination: Airports.yvr,
      departTime: '9:15 AM',
      arriveTime: '11:32 AM',
      departGate: 'B14',
      arriveGate: '—',
      departTerminal: 'Terminal 3',
      arriveTerminal: 'Terminal M',
      duration: '5h 17m',
      distance: '3,355 km',
      statusLine: 'Delayed · Now departs 9:15 AM',
      subStatusLine: '1h 15min Late',
      aircraft: 'Boeing 737 MAX 8',
      registration: 'C-FLKD',
      aircraftAge: 'First flight Jun 2021 · 5 years old',
      onTimePct: '31%',
      avgDelay: '38m',
      trackedFlights: 21,
      delayBuckets: _buckets(
        early: 5,
        onTime: 31,
        late15: 22,
        late30: 19,
        late45: 21,
        canceled: 2,
        diverted: 0,
      ),
    ),
    Flight(
      id: 'ac857',
      airline: Airlines.airCanada,
      flightNumber: 'AC 857',
      status: FlightStatus.scheduled,
      dayLabel: 'SAT, JUL 25',
      dateLabel: 'SAT, 25 JUL',
      origin: Airports.lhr,
      destination: Airports.yyz,
      departTime: '12:05 PM',
      arriveTime: '3:05 PM',
      departGate: 'A23',
      arriveGate: '—',
      departTerminal: 'Terminal 2',
      arriveTerminal: 'Terminal 1',
      duration: '8h 0m',
      distance: '5,711 km',
      statusLine: 'On Time',
      subStatusLine: 'Departs 12:05 PM',
      aircraft: 'Boeing 777-300ER',
      registration: 'C-FIVW',
      aircraftAge: 'First flight Feb 2013 · 13 years old',
      onTimePct: '40%',
      avgDelay: '6m',
      trackedFlights: 41,
      delayBuckets: _buckets(
        early: 51,
        onTime: 40,
        late15: 5,
        late30: 2,
        late45: 2,
        canceled: 0,
        diverted: 0,
      ),
    ),
    Flight(
      id: 'ac115',
      airline: Airlines.airCanada,
      flightNumber: 'AC 115',
      status: FlightStatus.landed,
      dayLabel: 'TODAY · SUN, JUL 19',
      dateLabel: 'SUN, 19 JUL',
      origin: Airports.yyz,
      destination: Airports.yvr,
      departTime: '5:30 PM',
      arriveTime: '7:33 PM',
      departGate: 'D40',
      arriveGate: 'C48',
      departTerminal: 'Terminal 1',
      arriveTerminal: 'Terminal M',
      duration: '5h 3m',
      distance: '3,355 km',
      statusLine: 'Arrived 7:33 PM',
      subStatusLine: 'Landed 7:26 PM  ·  Gate arrival 7:33 PM',
      aircraft: 'Airbus A330-300',
      registration: 'C-GFAF',
      aircraftAge: 'First Flight: Aug 14, 2009 · 17 years old',
      onTimePct: '61%',
      avgDelay: '12m',
      trackedFlights: 29,
      delayBuckets: _buckets(
        early: 17,
        onTime: 61,
        late15: 13,
        late30: 5,
        late45: 4,
        canceled: 0,
        diverted: 0,
      ),
    ),
    Flight(
      id: 'ws706',
      airline: Airlines.westJet,
      flightNumber: 'WS 706',
      status: FlightStatus.landed,
      dayLabel: 'SUN, JUL 12',
      dateLabel: 'SUN, 12 JUL',
      origin: Airports.yvr,
      destination: Airports.yyz,
      departTime: '1:15 PM',
      arriveTime: '8:39 PM',
      departGate: 'B22',
      arriveGate: 'C31',
      departTerminal: 'Terminal M',
      arriveTerminal: 'Terminal 3',
      duration: '4h 24m',
      distance: '3,355 km',
      statusLine: 'Arrived 8:39 PM',
      subStatusLine: 'On Time · Departed 1:15 PM',
      aircraft: 'Boeing 737-800',
      registration: 'C-GWSV',
      aircraftAge: 'First flight 2015 · 11 years old',
      onTimePct: '55%',
      avgDelay: '10m',
      trackedFlights: 18,
      delayBuckets: _buckets(
        early: 20,
        onTime: 55,
        late15: 15,
        late30: 6,
        late45: 4,
        canceled: 0,
        diverted: 0,
      ),
    ),
  ];

  static List<Flight> get upcoming =>
      all.where((f) => !f.isPast).toList(growable: false);
  static List<Flight> get past =>
      all.where((f) => f.isPast).toList(growable: false);

  static Flight? byId(String id) {
    for (final f in all) {
      if (f.id == id) return f;
    }
    return null;
  }

  static const addFlightShortcuts = [
    AddFlightShortcut(title: 'Return Flight', subtitle: 'LHR → YYZ'),
    AddFlightShortcut(
      title: 'Alternatives for My Next Flight',
      subtitle: 'YYZ → LHR · Today',
    ),
  ];

  static const addFlightSuggestions = [
    AddFlightSuggestion(
      badgeCode: 'F8',
      badgeColor: Color(0xFF2B2B2B),
      name: 'Flair',
      codes: 'F8 · FLE',
    ),
    AddFlightSuggestion(
      badgeCode: 'AC',
      badgeColor: Color(0xFFE01F2D),
      name: 'Air Canada',
      codes: 'AC · ACA',
    ),
    AddFlightSuggestion(
      badgeCode: '🇨🇦',
      badgeColor: null,
      name: 'Lester B. Pearson Intl.',
      codes: 'YYZ · CYYZ · Toronto',
    ),
    AddFlightSuggestion(
      badgeCode: '🇨🇦',
      badgeColor: null,
      name: 'Vancouver Intl.',
      codes: 'YVR · CYVR · Vancouver',
    ),
  ];

  static const friends = [
    Friend(
      name: 'Sarah Chen',
      initials: 'SC',
      color: Color(0xFF6B5AE0),
      flightLabel: 'AC 103',
      route: 'YYZ → YVR',
      status: FlightStatus.inAir,
      statusNote: 'Landing in 42m',
    ),
    Friend(
      name: 'Marcus Webb',
      initials: 'MW',
      color: Color(0xFF0FA96B),
      flightLabel: 'F8 202',
      route: 'YVR → YYZ',
      status: FlightStatus.scheduled,
      statusNote: 'Departs 6:20 PM',
    ),
    Friend(
      name: 'Priya Patel',
      initials: 'PP',
      color: Color(0xFFE0722F),
      flightLabel: 'AC 848',
      route: 'YYZ → LHR',
      status: FlightStatus.landed,
      statusNote: 'Landed 2:14 PM',
    ),
    Friend(
      name: 'Tom Okafor',
      initials: 'TO',
      color: Color(0xFFD14B8F),
      flightLabel: 'WS 3410',
      route: 'YOW → YYZ',
      status: FlightStatus.delayed,
      statusNote: 'Now departs 8:05 PM',
    ),
  ];

  static const profile = Profile(name: 'Luca Spinazzola', initials: 'LS');

  static const stats = TravelStats(
    flights: 7,
    longHaul: 2,
    distanceKm: 28359,
    aroundWorld: '0.7x around the world',
    flightTime: '1d 16h',
    airports: 5,
    airlines: 4,
    monthFlights: 3,
    monthLabel: 'flights in July',
  );
}

/// Kept for the map backdrop and any legacy references — the live AC 856 flight.
const demoFlight = MockFlights.live;
