import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/cine_inputs.dart';
import '../widgets/movie_cards.dart';

class HomeScreen extends StatefulWidget {
  final String selectedLocation;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<Movie> onMovieTap;
  final VoidCallback onSearchTap;
  final VoidCallback onSeeAllTap;

  const HomeScreen({
    super.key,
    required this.selectedLocation,
    required this.onLocationChanged,
    required this.onMovieTap,
    required this.onSearchTap,
    required this.onSeeAllTap,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _pickLocation() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: CineBookColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select City',
                style: TextStyle(
                  color: CineBookColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              ...SampleData.locations.map((loc) {
                final selected = loc == widget.selectedLocation;
                return ListTile(
                  leading: Icon(
                    Icons.location_on_rounded,
                    color: selected ? CineBookColors.primary : CineBookColors.textSecondary,
                  ),
                  title: Text(
                    loc,
                    style: TextStyle(
                      color: CineBookColors.textPrimary,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                  trailing: selected
                      ? const Icon(Icons.check_rounded, color: CineBookColors.primary)
                      : null,
                  onTap: () {
                    widget.onLocationChanged(loc);
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final featured = SampleData.movies.firstWhere((m) => m.isFeatured);
    final nowShowing = SampleData.movies.where((m) => m.isNowShowing).toList();
    final comingSoon = SampleData.movies.where((m) => m.isComingSoon).toList();
    final popular = SampleData.movies.where((m) => m.isPopular).toList();

    return Scaffold(
      backgroundColor: CineBookColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: CineBookSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar: Greeting + Location selector
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  CineBookSpacing.md,
                  CineBookSpacing.md,
                  CineBookSpacing.md,
                  CineBookSpacing.sm,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome to CineBook',
                          style: TextStyle(
                            color: CineBookColors.textPrimary,
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Book your next cinema experience',
                          style: TextStyle(
                            color: CineBookColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: _pickLocation,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: CineBookColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: CineBookColors.border),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on_rounded,
                              color: CineBookColors.primary,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.selectedLocation.split(',').first,
                              style: const TextStyle(
                                color: CineBookColors.textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: CineBookColors.textSecondary,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: CineBookSpacing.md,
                  vertical: CineBookSpacing.sm,
                ),
                child: CineSearchField(
                  readOnly: true,
                  onTap: widget.onSearchTap,
                  hintText: 'Search movies...',
                ),
              ),

              const SizedBox(height: CineBookSpacing.sm),

              // Featured Movie Banner
              FeaturedMovieBanner(
                movie: featured,
                onTap: () => widget.onMovieTap(featured),
                onBookNow: () => widget.onMovieTap(featured),
              ),

              const SizedBox(height: CineBookSpacing.lg),

              // Now Showing Carousel
              SectionHeader(
                title: 'Now Showing',
                actionLabel: 'See all',
                onActionTap: widget.onSeeAllTap,
              ),
              const SizedBox(height: 12),
              _MovieCarousel(movies: nowShowing, onMovieTap: widget.onMovieTap),

              const SizedBox(height: CineBookSpacing.lg),

              // Coming Soon Carousel
              SectionHeader(
                title: 'Coming Soon',
                actionLabel: 'See all',
                onActionTap: widget.onSeeAllTap,
              ),
              const SizedBox(height: 12),
              _MovieCarousel(movies: comingSoon, onMovieTap: widget.onMovieTap),

              const SizedBox(height: CineBookSpacing.lg),

              // Popular This Week
              SectionHeader(
                title: 'Popular This Week',
                actionLabel: 'Explore',
                onActionTap: widget.onSeeAllTap,
              ),
              const SizedBox(height: 12),
              _MovieCarousel(movies: popular, onMovieTap: widget.onMovieTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _MovieCarousel extends StatelessWidget {
  final List<Movie> movies;
  final ValueChanged<Movie> onMovieTap;

  const _MovieCarousel({required this.movies, required this.onMovieTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 262,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
        itemCount: movies.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final movie = movies[index];
          return MoviePosterCard(
            movie: movie,
            onTap: () => onMovieTap(movie),
          );
        },
      ),
    );
  }
}
