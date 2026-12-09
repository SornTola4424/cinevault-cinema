import 'package:flutter/material.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/cine_buttons.dart';
import '../widgets/ticket_widgets.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onMyTicketsTap;

  const ProfileScreen({super.key, required this.onMyTicketsTap});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      _ProfileMenuItem(
        icon: Icons.confirmation_num_outlined,
        title: 'My Tickets',
        onTap: onMyTicketsTap,
      ),
      _ProfileMenuItem(
        icon: Icons.favorite_border_rounded,
        title: 'Favorites',
        onTap: () => showCineToast(context, 'Favorites list opened (sample UI).'),
      ),
      _ProfileMenuItem(
        icon: Icons.notifications_none_rounded,
        title: 'Notifications',
        onTap: () => showCineToast(context, 'Notifications are enabled.'),
      ),
      _ProfileMenuItem(
        icon: Icons.language_rounded,
        title: 'Language',
        trailingText: 'English',
        onTap: () => showCineToast(context, 'Language: English (US).'),
      ),
      _ProfileMenuItem(
        icon: Icons.dark_mode_outlined,
        title: 'Theme',
        trailingText: 'Cinematic Dark',
        onTap: () => showCineToast(context, 'CineBook Dark Theme active.'),
      ),
      _ProfileMenuItem(
        icon: Icons.help_outline_rounded,
        title: 'Help Center',
        onTap: () => showCineToast(context, 'CineBook Help Center (UI preview).'),
      ),
      _ProfileMenuItem(
        icon: Icons.info_outline_rounded,
        title: 'About',
        trailingText: 'v1.0.0',
        onTap: () => showCineToast(context, 'CineBook Cinema UI • v1.0.0'),
      ),
    ];

    return Scaffold(
      backgroundColor: CineBookColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(CineBookSpacing.md),
          child: Column(
            children: [
              const SizedBox(height: 8),
              // User Avatar & Info Card
              Container(
                padding: const EdgeInsets.all(CineBookSpacing.md),
                decoration: BoxDecoration(
                  color: CineBookColors.surface,
                  borderRadius: BorderRadius.circular(CineBookSpacing.radiusXl),
                  border: Border.all(color: CineBookColors.border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CineBookColors.primary.withValues(alpha: 0.2),
                        border: Border.all(
                          color: CineBookColors.primary,
                          width: 1.5,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'AM',
                          style: TextStyle(
                            color: CineBookColors.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alex Mercer',
                            style: TextStyle(
                              color: CineBookColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'alex.mercer@cinebook.app',
                            style: TextStyle(
                              color: CineBookColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          showCineToast(context, 'Edit Profile (UI preview).'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: CineBookColors.textPrimary,
                        side: const BorderSide(color: CineBookColors.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      child: const Text(
                        'Edit',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Menu List Tiles
              Material(
                color: CineBookColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(CineBookSpacing.radiusLg),
                  side: const BorderSide(color: CineBookColors.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: List.generate(menuItems.length, (index) {
                    final item = menuItems[index];
                    return Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            item.icon,
                            color: CineBookColors.textPrimary,
                            size: 22,
                          ),
                          title: Text(
                            item.title,
                            style: const TextStyle(
                              color: CineBookColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (item.trailingText != null)
                                Padding(
                                  padding: const EdgeInsets.only(right: 6),
                                  child: Text(
                                    item.trailingText!,
                                    style: const TextStyle(
                                      color: CineBookColors.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              const Icon(
                                Icons.chevron_right_rounded,
                                color: CineBookColors.textSecondary,
                                size: 20,
                              ),
                            ],
                          ),
                          onTap: item.onTap,
                        ),
                        if (index < menuItems.length - 1)
                          const Divider(
                            height: 1,
                            indent: 56,
                            color: CineBookColors.border,
                          ),
                      ],
                    );
                  }),
                ),
              ),

              const SizedBox(height: 24),

              // Logout Button
              CineSecondaryButton(
                label: 'Logout',
                icon: Icons.logout_rounded,
                onPressed: () async {
                  final ok = await showCineConfirmDialog(
                    context,
                    title: 'Logout',
                    message: 'Are you sure you want to sign out of CineBook?',
                    confirmLabel: 'Logout',
                  );
                  if (ok && context.mounted) {
                    showCineToast(context, 'Signed out (UI preview).');
                  }
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileMenuItem {
  final IconData icon;
  final String title;
  final String? trailingText;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    this.trailingText,
    required this.onTap,
  });
}
