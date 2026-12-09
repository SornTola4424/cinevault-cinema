import 'package:flutter/material.dart';
import '../theme/cinebook_theme.dart';

class CineSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final Widget? trailing;

  const CineSearchField({
    super.key,
    this.controller,
    this.hintText = 'Search movies...',
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      style: const TextStyle(color: CineBookColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: CineBookColors.textSecondary,
          size: 20,
        ),
        suffixIcon: trailing,
      ),
    );
  }
}

class GenreFilterBar extends StatelessWidget {
  final List<String> genres;
  final String selectedGenre;
  final ValueChanged<String> onSelected;

  const GenreFilterBar({
    super.key,
    required this.genres,
    required this.selectedGenre,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
        itemCount: genres.length,
        separatorBuilder: (_, _) => const SizedBox(width: CineBookSpacing.sm),
        itemBuilder: (context, index) {
          final genre = genres[index];
          final isSelected = genre == selectedGenre;
          return ChoiceChip(
            label: Text(genre),
            selected: isSelected,
            onSelected: (_) => onSelected(genre),
            showCheckmark: false,
            selectedColor: CineBookColors.primary,
            backgroundColor: CineBookColors.surface,
            side: BorderSide(
              color: isSelected ? CineBookColors.primary : CineBookColors.border,
            ),
            labelStyle: TextStyle(
              color: isSelected ? CineBookColors.textPrimary : CineBookColors.textSecondary,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          );
        },
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          if (actionLabel != null && onActionTap != null)
            GestureDetector(
              onTap: onActionTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  actionLabel!,
                  style: const TextStyle(
                    color: CineBookColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CineBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CineBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: CineBookColors.surface,
        border: Border(
          top: BorderSide(color: CineBookColors.border, width: 1),
        ),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        backgroundColor: CineBookColors.surface,
        indicatorColor: CineBookColors.primary.withValues(alpha: 0.16),
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: CineBookColors.textSecondary),
            selectedIcon: Icon(Icons.home_rounded, color: CineBookColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined, color: CineBookColors.textSecondary),
            selectedIcon: Icon(Icons.explore_rounded, color: CineBookColors.primary),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.confirmation_num_outlined, color: CineBookColors.textSecondary),
            selectedIcon: Icon(Icons.confirmation_num_rounded, color: CineBookColors.primary),
            label: 'Tickets',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded, color: CineBookColors.textSecondary),
            selectedIcon: Icon(Icons.person_rounded, color: CineBookColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
