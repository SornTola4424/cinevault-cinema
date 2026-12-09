import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/booking_widgets.dart';
import '../widgets/cine_artwork.dart';
import '../widgets/cine_buttons.dart';

class MovieDetailsScreen extends StatefulWidget {
  final Movie movie;
  final String selectedLocation;
  final void Function(Movie movie, Cinema cinema, String date, String showtime)
      onSelectSeats;
  final void Function(Movie movie, String date, String showtime)
      onChooseCinema;

  const MovieDetailsScreen({
    super.key,
    required this.movie,
    required this.selectedLocation,
    required this.onSelectSeats,
    required this.onChooseCinema,
  });

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  String _selectedDate = SampleData.dates.first;
  String _selectedShowtime = SampleData.showtimes[3]; // 07:45 PM
  final Cinema _selectedCinema = SampleData.cinemas.first;
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Scaffold(
      backgroundColor: CineBookColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Full-width cinematic backdrop + overlapping poster
                SizedBox(
                  height: 310,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        height: 245,
                        width: double.infinity,
                        child: CineArtwork(movie: movie, useBackdrop: true),
                      ),
                      Container(
                        height: 245,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.45),
                              CineBookColors.background,
                            ],
                          ),
                        ),
                      ),
                      // Top back & favorite buttons
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: CineBookSpacing.md,
                            vertical: CineBookSpacing.sm,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _CircleIconButton(
                                icon: Icons.arrow_back_ios_new_rounded,
                                onTap: () => Navigator.of(context).pop(),
                              ),
                              _CircleIconButton(
                                icon: _isFavorite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                iconColor: _isFavorite
                                    ? CineBookColors.primary
                                    : CineBookColors.textPrimary,
                                onTap: () {
                                  setState(() => _isFavorite = !_isFavorite);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Overlapping poster + title block
                      Positioned(
                        left: CineBookSpacing.md,
                        right: CineBookSpacing.md,
                        bottom: 0,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              width: 110,
                              height: 158,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  CineBookSpacing.radiusLg,
                                ),
                                border: Border.all(
                                  color: CineBookColors.border,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.55),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: CineArtwork(
                                movie: movie,
                                borderRadius: BorderRadius.circular(
                                  CineBookSpacing.radiusLg,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      movie.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: CineBookColors.textPrimary,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.4,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star_rounded,
                                          color: CineBookColors.seatPremium,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${movie.rating.toStringAsFixed(1)} / 10',
                                          style: const TextStyle(
                                            color: CineBookColors.textPrimary,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        const Icon(
                                          Icons.schedule_rounded,
                                          color: CineBookColors.textSecondary,
                                          size: 15,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          movie.runtime,
                                          style: const TextStyle(
                                            color: CineBookColors.textSecondary,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: [
                                        ...movie.genres.map(
                                          (g) => Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 9,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: CineBookColors.surface,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                color: CineBookColors.border,
                                              ),
                                            ),
                                            child: Text(
                                              g,
                                              style: const TextStyle(
                                                color: CineBookColors.textSecondary,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: CineBookSpacing.md),

                // Release date & Director
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CineBookSpacing.md,
                  ),
                  child: Row(
                    children: [
                      _MetaPill(
                        icon: Icons.calendar_today_rounded,
                        label: 'Released ${movie.releaseDate}',
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MetaPill(
                          icon: Icons.movie_creation_outlined,
                          label: 'Dir. ${movie.director}',
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: CineBookSpacing.lg),

                // Synopsis
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CineBookSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Synopsis',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        movie.synopsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              height: 1.55,
                            ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: CineBookSpacing.lg),

                // Director & Cast
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CineBookSpacing.md,
                  ),
                  child: Text(
                    'Cast & Crew',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 104,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: CineBookSpacing.md,
                    ),
                    itemCount: movie.cast.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final member = movie.cast[index];
                      return SizedBox(
                        width: 74,
                        child: Column(
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: CineBookColors.surface,
                                border: Border.all(
                                  color: member.accentColor.withValues(alpha: 0.7),
                                  width: 1.5,
                                ),
                              ),
                              child: ClipOval(
                                child: Image.network(
                                  member.avatarUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => Center(
                                    child: Text(
                                      member.name
                                          .split(' ')
                                          .map((e) => e[0])
                                          .take(2)
                                          .join(),
                                      style: const TextStyle(
                                        color: CineBookColors.textPrimary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              member.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: CineBookColors.textPrimary,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              member.role,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: CineBookColors.textSecondary,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: CineBookSpacing.lg),

                // Cinema selection area
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CineBookSpacing.md,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Cinema',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      GestureDetector(
                        onTap: () => widget.onChooseCinema(
                          movie,
                          _selectedDate,
                          _selectedShowtime,
                        ),
                        child: const Text(
                          'Change Cinema',
                          style: TextStyle(
                            color: CineBookColors.primary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CineBookSpacing.md,
                  ),
                  child: GestureDetector(
                    onTap: () => widget.onChooseCinema(
                      movie,
                      _selectedDate,
                      _selectedShowtime,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: CineBookColors.surface,
                        borderRadius: BorderRadius.circular(
                          CineBookSpacing.radiusMd,
                        ),
                        border: Border.all(color: CineBookColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.theaters_rounded,
                            color: CineBookColors.primary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _selectedCinema.name,
                                  style: const TextStyle(
                                    color: CineBookColors.textPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${_selectedCinema.address} • ${_selectedCinema.distance}',
                                  style: const TextStyle(
                                    color: CineBookColors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: CineBookColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: CineBookSpacing.lg),

                // Date Selector
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CineBookSpacing.md,
                  ),
                  child: Text(
                    'Select Date',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 12),
                DateSelector(
                  dates: SampleData.dates,
                  selectedDate: _selectedDate,
                  onSelected: (d) => setState(() => _selectedDate = d),
                ),

                const SizedBox(height: CineBookSpacing.lg),

                // Showtime chips
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CineBookSpacing.md,
                  ),
                  child: Text(
                    'Select Showtime',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 12),
                ShowtimeSelector(
                  showtimes: _selectedCinema.showtimes,
                  selectedShowtime: _selectedShowtime,
                  onSelected: (t) => setState(() => _selectedShowtime = t),
                ),
              ],
            ),
          ),

          // Fixed bottom CTA
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(CineBookSpacing.md),
              decoration: const BoxDecoration(
                color: CineBookColors.surface,
                border: Border(top: BorderSide(color: CineBookColors.border)),
              ),
              child: SafeArea(
                top: false,
                child: CinePrimaryButton(
                  label: 'Select Seats',
                  icon: Icons.event_seat_rounded,
                  onPressed: () => widget.onSelectSeats(
                    movie,
                    _selectedCinema,
                    _selectedDate,
                    _selectedShowtime,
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

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.icon,
    this.iconColor = CineBookColors.textPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: CineBookColors.background.withValues(alpha: 0.72),
          shape: BoxShape.circle,
          border: Border.all(color: CineBookColors.border),
        ),
        child: Icon(icon, color: iconColor, size: 18),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: CineBookColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: CineBookColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: CineBookColors.primary),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: CineBookColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
