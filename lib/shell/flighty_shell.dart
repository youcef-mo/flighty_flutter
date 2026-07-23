import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../data/mock_flights.dart';
import '../map/flight_map.dart';
import '../sheet/add_flight_sheet.dart';
import '../sheet/my_flights_sheet.dart';
import '../theme.dart';
import '../widgets/detail_action_bar.dart';
import '../widgets/liquid_glass_bottom_bar.dart';
import 'app_tab.dart';

/// The Flighty look shared by every tab: a persistent globe backdrop, floating
/// map controls, the draggable content sheet, and the floating bottom bar that
/// swaps to a detail action bar while a flight is open.
class FlightyShell extends StatefulWidget {
  const FlightyShell({super.key});

  @override
  State<FlightyShell> createState() => _FlightyShellState();
}

class _FlightyShellState extends State<FlightyShell> {
  FlightyTab _tab = FlightyTab.flights;
  Flight? _detailFlight;
  double _sheetExtent = 0.44;

  static const _tabs = [
    LiquidGlassBottomBarTab(label: 'My Flights', icon: Icons.flight),
    LiquidGlassBottomBarTab(label: 'Friends', icon: Icons.people_outline),
    LiquidGlassBottomBarTab(label: 'Passport', icon: Icons.person_outline),
  ];

  @override
  Widget build(BuildContext context) {
    // As the sheet expands, gently scale + dim the globe — the parallax
    // touch the reference video doesn't have.
    final t = ((_sheetExtent - 0.44) / 0.5).clamp(0.0, 1.0);
    final mapScale = 1.0 + t * 0.06;
    final mapDim = t * 0.45;
    final showDetail = _detailFlight != null;

    return Scaffold(
      backgroundColor: FlightyColors.space,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Transform.scale(
            scale: mapScale,
            child: const FlightMap(flight: MockFlights.live),
          ),
          IgnorePointer(
            child: ColoredBox(color: Colors.black.withValues(alpha: mapDim)),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 12,
            child: const _ControlRail(),
          ),
          MyFlightsSheet(
            activeTab: _tab,
            detailFlight: _detailFlight,
            onOpenDetail: (f) => setState(() => _detailFlight = f),
            onCloseDetail: () => setState(() => _detailFlight = null),
            onExtentChanged: (e) => setState(() => _sheetExtent = e),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: showDetail
                    ? Padding(
                        key: const ValueKey('detail-bar'),
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                        child: DetailActionBar(flight: _detailFlight!),
                      )
                    : LiquidGlassBottomBar(
                        key: const ValueKey('tab-bar'),
                        bottomPadding: 8,
                        tabs: _tabs,
                        selectedIndex: _tab.index,
                        onTabSelected: (i) =>
                            setState(() => _tab = FlightyTab.values[i]),
                        extraButton: LiquidGlassBottomBarExtraButton(
                          icon: Icons.search,
                          label: 'Add Flight',
                          onTap: () => showAddFlightSheet(context),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlRail extends StatelessWidget {
  const _ControlRail();

  static const _icons = [
    Icons.map_outlined,
    Icons.airplanemode_active_outlined,
    Icons.cloud_outlined,
    Icons.near_me_outlined,
    Icons.sensors,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          for (final (i, icon) in _icons.indexed) ...[
            if (i != 0)
              Container(width: 26, height: 0.5, color: Colors.white12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
              child: Icon(icon, size: 19, color: Colors.white),
            ),
          ],
        ],
      ),
    );
  }
}
