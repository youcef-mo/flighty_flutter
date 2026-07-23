import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/flight.dart';
import '../screens/friends_screen.dart';
import '../screens/my_flights_screen.dart';
import '../screens/passport_screen.dart';
import '../shell/app_tab.dart';
import '../theme.dart';
import 'flight_detail.dart';

/// The draggable sheet over the globe. It hosts whichever tab screen is active,
/// and swaps to the full flight detail when a card is tapped — exactly like the
/// app. The shell owns the tab + detail state; this widget owns the drag.
class MyFlightsSheet extends StatefulWidget {
  const MyFlightsSheet({
    super.key,
    required this.activeTab,
    required this.detailFlight,
    required this.onOpenDetail,
    required this.onCloseDetail,
    this.onExtentChanged,
  });

  final FlightyTab activeTab;
  final Flight? detailFlight;
  final ValueChanged<Flight> onOpenDetail;
  final VoidCallback onCloseDetail;
  final ValueChanged<double>? onExtentChanged;

  @override
  State<MyFlightsSheet> createState() => _MyFlightsSheetState();
}

class _MyFlightsSheetState extends State<MyFlightsSheet> {
  final _controller = DraggableScrollableController();

  static const _minExtent = 0.16;
  static const _midExtent = 0.44;
  static const _maxExtent = 0.94;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      widget.onExtentChanged?.call(_controller.size);
    });
  }

  @override
  void didUpdateWidget(covariant MyFlightsSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wasDetail = oldWidget.detailFlight != null;
    final isDetail = widget.detailFlight != null;
    if (isDetail && !wasDetail) {
      _animateTo(_maxExtent);
    } else if (!isDetail && wasDetail) {
      _animateTo(_midExtent);
    }
  }

  void _animateTo(double extent) {
    if (!_controller.isAttached) return;
    _controller.animateTo(
      extent,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openDetail(Flight flight) {
    HapticFeedback.selectionClick();
    widget.onOpenDetail(flight);
  }

  void _closeDetail() {
    HapticFeedback.selectionClick();
    widget.onCloseDetail();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: _controller,
      initialChildSize: _midExtent,
      minChildSize: _minExtent,
      maxChildSize: _maxExtent,
      snap: true,
      snapSizes: const [_minExtent, _midExtent, _maxExtent],
      builder: (context, scrollController) {
        return DecoratedBox(
          decoration: const BoxDecoration(
            color: FlightyColors.sheetBg,
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            boxShadow: [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 30,
                offset: Offset(0, -6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Column(
              children: [
                const _GrabHandle(),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    child: _content(scrollController),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _content(ScrollController scrollController) {
    final detail = widget.detailFlight;
    if (detail != null) {
      return FlightDetail(
        key: const ValueKey('detail'),
        flight: detail,
        scrollController: scrollController,
        onClose: _closeDetail,
      );
    }
    switch (widget.activeTab) {
      case FlightyTab.flights:
        return MyFlightsScreen(
          key: const ValueKey('flights'),
          scrollController: scrollController,
          onFlightTap: _openDetail,
        );
      case FlightyTab.friends:
        return FriendsScreen(
          key: const ValueKey('friends'),
          scrollController: scrollController,
        );
      case FlightyTab.passport:
        return PassportScreen(
          key: const ValueKey('passport'),
          scrollController: scrollController,
        );
    }
  }
}

class _GrabHandle extends StatelessWidget {
  const _GrabHandle();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 8),
      width: 36,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
