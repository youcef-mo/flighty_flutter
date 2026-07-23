import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../data/mock_flights.dart';
import '../theme.dart';
import '../widgets/chips.dart';
import '../widgets/screen_header.dart';

/// The Friends tab: filter chips over a list of friend cards, each showing the
/// friend's tracked flight and its status.
class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.only(top: 8, bottom: 120),
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
          child: ScreenHeader(
            title: 'Friends',
            profile: MockFlights.profile,
            showMore: true,
          ),
        ),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Row(
            children: [
              FlightyChip(label: 'Everyone', selected: true),
              SizedBox(width: 8),
              FlightyChip(label: 'Today'),
              SizedBox(width: 12),
              Text(
                '+ Add Friend',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: FlightyColors.blue,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (final friend in MockFlights.friends)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: _FriendCard(friend: friend),
          ),
      ],
    );
  }
}

class _FriendCard extends StatelessWidget {
  const _FriendCard({required this.friend});

  final Friend friend;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlightyColors.cardBg,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration:
                BoxDecoration(color: friend.color, shape: BoxShape.circle),
            child: Text(
              friend.initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  friend.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: FlightyColors.textDark,
                  ),
                ),
                Text(
                  '${friend.route} · ${friend.flightLabel}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: FlightyColors.textGray,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusText(status: friend.status),
              Text(
                friend.statusNote,
                style: const TextStyle(
                  fontSize: 11,
                  color: FlightyColors.textGray,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
