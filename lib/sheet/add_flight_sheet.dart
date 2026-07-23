import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../data/mock_flights.dart';
import '../theme.dart';

/// Present the Add Flight search modal — a near-full-height sheet that opens
/// with the search field focused so the keyboard comes straight up.
Future<void> showAddFlightSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: FlightyColors.sheetBg,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (_) => const AddFlightSheet(),
  );
}

/// The Add Flight search content: smart shortcuts, frequently used, and Find by
/// Route, with the search field focused on open. All rows are mock.
class AddFlightSheet extends StatefulWidget {
  const AddFlightSheet({super.key});

  @override
  State<AddFlightSheet> createState() => _AddFlightSheetState();
}

class _AddFlightSheetState extends State<AddFlightSheet> {
  final _focusNode = FocusNode();
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Let the sheet's presentation settle before summoning the keyboard, or
    // the focus request can get dropped (mirrors the KMP reference).
    Future.delayed(const Duration(milliseconds: 350), () {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets.bottom;
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.92,
      child: Padding(
        padding: EdgeInsets.only(bottom: viewInsets),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Add Flight',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: FlightyColors.textDark,
                    ),
                  ),
                ),
                _CloseButton(onTap: () => Navigator.of(context).maybePop()),
              ],
            ),
            const SizedBox(height: 2),
            const Text(
              'Enter airline, airport, or flight',
              style: TextStyle(fontSize: 13, color: FlightyColors.textGray),
            ),
            const SizedBox(height: 12),
            _SearchField(controller: _controller, focusNode: _focusNode),
            const SizedBox(height: 14),
            for (var i = 0; i < MockFlights.addFlightShortcuts.length; i++)
              _ShortcutRow(
                shortcut: MockFlights.addFlightShortcuts[i],
                icon: i == 0 ? Icons.u_turn_left : Icons.flight,
              ),
            const _SectionLabel('FREQUENTLY USED'),
            for (final suggestion in MockFlights.addFlightSuggestions)
              _SuggestionRow(suggestion: suggestion),
            const _SectionLabel('MORE'),
            const _MoreRow(),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.focusNode});

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      style: const TextStyle(fontSize: 14, color: FlightyColors.textDark),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: FlightyColors.chipBg,
        hintText: 'Flair, YYZ, or F8123',
        hintStyle: const TextStyle(fontSize: 14, color: FlightyColors.textGray),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({required this.shortcut, required this.icon});

  final AddFlightShortcut shortcut;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: FlightyColors.textDark),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                shortcut.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: FlightyColors.textDark,
                ),
              ),
              Text(
                shortcut.subtitle,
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

class _SuggestionRow extends StatelessWidget {
  const _SuggestionRow({required this.suggestion});

  final AddFlightSuggestion suggestion;

  @override
  Widget build(BuildContext context) {
    final hasColor = suggestion.badgeColor != null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: suggestion.badgeColor ?? FlightyColors.chipBg,
              shape: BoxShape.circle,
            ),
            child: Text(
              suggestion.badgeCode,
              style: TextStyle(
                fontSize:
                    hasColor ? (suggestion.badgeCode.length > 2 ? 8 : 11) : 15,
                fontWeight: FontWeight.bold,
                color: hasColor ? Colors.white : FlightyColors.textDark,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                suggestion.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: FlightyColors.textDark,
                ),
              ),
              Text(
                suggestion.codes,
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

class _MoreRow extends StatelessWidget {
  const _MoreRow();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(Icons.flight, size: 18, color: FlightyColors.textDark),
          SizedBox(width: 12),
          Text(
            'Find by Route',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: FlightyColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w600,
          color: FlightyColors.textGray,
        ),
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 22,
      child: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: FlightyColors.chipBg,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.close, size: 16, color: FlightyColors.textDark),
      ),
    );
  }
}
