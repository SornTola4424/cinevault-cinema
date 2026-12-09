import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';

/// Displays movie poster or backdrop artwork with a cinematic gradient fallback
/// when offline or while loading.
class CineArtwork extends StatelessWidget {
  final Movie movie;
  final bool useBackdrop;
  final BorderRadius? borderRadius;
  final BoxFit fit;

  const CineArtwork({
    super.key,
    required this.movie,
    this.useBackdrop = false,
    this.borderRadius,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final url = useBackdrop ? movie.backdropUrl : movie.posterUrl;
    final child = Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _CinematicPlaceholder(movie: movie, useBackdrop: useBackdrop);
      },
      errorBuilder: (context, error, stackTrace) {
        return _CinematicPlaceholder(movie: movie, useBackdrop: useBackdrop);
      },
    );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return child;
  }
}

class _CinematicPlaceholder extends StatelessWidget {
  final Movie movie;
  final bool useBackdrop;

  const _CinematicPlaceholder({
    required this.movie,
    required this.useBackdrop,
  });

  @override
  Widget build(BuildContext context) {
    final palette = movie.artworkPalette;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette[0],
            palette[1],
            if (palette.length > 2) palette[2].withValues(alpha: 0.7),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (palette.length > 2 ? palette[2] : CineBookColors.primary)
                    .withValues(alpha: 0.25),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.movie_creation_outlined,
                    color: Colors.white.withValues(alpha: 0.7),
                    size: useBackdrop ? 36 : 28,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    movie.title.toUpperCase(),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: useBackdrop ? 15 : 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
