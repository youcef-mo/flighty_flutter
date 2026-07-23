import 'package:flighty_flutter/data/flight.dart';
import 'package:flighty_flutter/data/mock_flights.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MockFlights', () {
    test('has five flights', () {
      expect(MockFlights.all, hasLength(5));
    });

    test('upcoming excludes landed, past is only landed', () {
      expect(MockFlights.upcoming.every((f) => !f.isPast), isTrue);
      expect(MockFlights.past.every((f) => f.isPast), isTrue);
      expect(
        MockFlights.upcoming.length + MockFlights.past.length,
        MockFlights.all.length,
      );
    });

    test('byId finds a known flight and returns null otherwise', () {
      expect(MockFlights.byId('ac115')?.flightNumber, 'AC 115');
      expect(MockFlights.byId('does-not-exist'), isNull);
    });

    test('the live flight is in the air and running late', () {
      expect(MockFlights.live.status, FlightStatus.inAir);
      expect(MockFlights.live.late, isTrue);
      expect(MockFlights.live.landingIn, isNotNull);
    });

    test('every flight carries the fields the detail view needs', () {
      for (final f in MockFlights.all) {
        expect(f.delayBuckets, isNotEmpty);
        expect(f.onTimePct, isNotEmpty);
        expect(f.aircraft, isNotEmpty);
      }
    });
  });

  test('Flight route getters format as expected', () {
    final f = MockFlights.byId('ac115')!;
    expect(f.cityRoute, 'Toronto to Vancouver');
    expect(f.routeLabel, 'YYZ → YVR');
    expect(f.number, f.flightNumber);
  });
}
