import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../theme.dart';
import 'glass_menu.dart';

/// The screen-title row Flighty puts on every tab: bold title on the left,
/// share action and the profile avatar (with its account menu) on the right.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    required this.profile,
    this.showMore = false,
  });

  final String title;
  final Profile profile;
  final bool showMore;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.4,
              color: FlightyColors.textDark,
            ),
          ),
        ),
        if (showMore) ...[
          const Icon(Icons.more_horiz, size: 20, color: FlightyColors.textDark),
          const SizedBox(width: 14),
        ],
        const Icon(Icons.ios_share, size: 20, color: FlightyColors.textDark),
        const SizedBox(width: 12),
        _ProfileAvatarMenu(profile: profile),
      ],
    );
  }
}

class _ProfileAvatarMenu extends StatelessWidget {
  const _ProfileAvatarMenu({required this.profile});

  final Profile profile;

  void _open(BuildContext context) {
    // Anchor the menu under the avatar, like the old dropdown position.
    final box = context.findRenderObject() as RenderBox?;
    final overlay = Navigator.of(context, rootNavigator: true)
        .context
        .findRenderObject() as RenderBox?;
    Rect? anchor;
    if (box != null && overlay != null && box.hasSize) {
      anchor = box.localToGlobal(Offset.zero, ancestor: overlay) & box.size;
    }
    showGlassMenu(
      context: context,
      anchor: anchor,
      children: [
        _ProfileHeader(profile: profile),
        const GlassMenuDivider(),
        const GlassMenuRow(
          label: 'Manage Friends',
          leadingIcon: Icons.people_outline,
        ),
        const GlassMenuRow(label: 'Settings', leadingIcon: Icons.tune),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Account',
      child: GestureDetector(
        onTap: () => _open(context),
        child: ProfileAvatar(profile: profile, size: 34),
      ),
    );
  }
}

/// The account row at the top of the profile glass menu: avatar + name and a
/// muted "Edit Profile" subtitle. Dismiss-only (mock).
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).maybePop(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Row(
          children: [
            ProfileAvatar(profile: profile, size: 30),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  profile.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: GlassMenuColors.label,
                  ),
                ),
                const Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontSize: 12,
                    color: GlassMenuColors.secondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The blue→purple gradient initials avatar shown in headers and the menu.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.profile, this.size = 34});

  final Profile profile;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [FlightyColors.blue, Color(0xFF7C4DE0)],
        ),
      ),
      child: Text(
        profile.initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.36,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
