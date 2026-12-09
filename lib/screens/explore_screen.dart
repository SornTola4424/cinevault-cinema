import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/cine_inputs.dart';
import '../widgets/movie_cards.dart';
import '../widgets/ticket_widgets.dart';

/// Combines Screen 3 (Explore Movies) and Screen 12 (Search Results and Empty State).
class ExploreScreen extends StatefulWidget {
  final ValueChanged<Movie> onMovieTap;
  final String initialQuery;

  const ExploreScreen({
    super.key,
    required this.onMovieTap,
    this.initialQuery = '',
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final TextEditingController _searchController;
  String _selectedGenre = 'All';
  String _sortBy = 'Highest Rated';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Movie> get _filteredMovies {
    final query = _searchController.text.trim().toLowerCase();
    final list = SampleData.movies.where((movie) {
      final matchesGenre =
          _selectedGenre == 'All' || movie.genres.contains(_selectedGenre);
      final matchesQuery = query.isEmpty ||
          movie.title.toLowerCase().contains(query) ||
          movie.genresText.toLowerCase().contains(query) ||
          movie.director.toLowerCase().contains(query);
      return matchesGenre && matchesQuery;
    }).toList();

    if (_sortBy == 'Highest Rated') {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (_sortBy == 'A–Z') {
      list.sort((a, b) => a.title.compareTo(b.title));
    }
    return list;
  }

  void _openSortSheet() {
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
                'Sort & Filter',
                style: TextStyle(
                  color: CineBookColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              ...['Highest Rated', 'A–Z', 'Release Order'].map((option) {
                final selected = _sortBy == option;
                return ListTile(
                  title: Text(
                    option,
                    style: TextStyle(
                      color: CineBookColors.textPrimary,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                  trailing: selected
                      ? const Icon(Icons.check_rounded, color: CineBookColors.primary)
                      : null,
                  onTap: () {
                    setState(() => _sortBy = option);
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
    final movies = _filteredMovies;
    final hasQuery = _searchController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: CineBookColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header + sort control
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
                  const Text(
                    'Explore Movies',
                    style: TextStyle(
                      color: CineBookColors.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                  GestureDetector(
                    onTap: _openSortSheet,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: CineBookColors.surface,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: CineBookColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.tune_rounded,
                            color: CineBookColors.primary,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _sortBy,
                            style: const TextStyle(
                              color: CineBookColors.textPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Search input
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: CineBookSpacing.md,
                vertical: CineBookSpacing.sm,
              ),
              child: CineSearchField(
                controller: _searchController,
                hintText: 'Search title, genre, or director...',
                onChanged: (_) => setState(() {}),
                trailing: hasQuery
                    ? IconButton(
                        icon: const Icon(
                          Icons.close_rounded,
                          color: CineBookColors.textSecondary,
                          size: 18,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
              ),
            ),

            const SizedBox(height: CineBookSpacing.xs),

            // Genre filter chips
            GenreFilterBar(
              genres: SampleData.genres,
              selectedGenre: _selectedGenre,
              onSelected: (g) => setState(() => _selectedGenre = g),
            ),

            const SizedBox(height: CineBookSpacing.md),

            // Two-column grid or Empty State (Screen 12)
            Expanded(
              child: movies.isEmpty
                  ? EmptyStateView(
                      icon: Icons.movie_filter_outlined,
                      title: 'No movies found',
                      subtitle:
                          'We couldn\'t find any matches for "${_searchController.text.trim()}". Try another search or clear your filters.',
                      actionLabel: 'Reset Search & Filters',
                      onAction: () {
                        _searchController.clear();
                        setState(() => _selectedGenre = 'All');
                      },
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        CineBookSpacing.md,
                        0,
                        CineBookSpacing.md,
                        CineBookSpacing.lg,
                      ),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 18,
                        childAspectRatio: 0.56,
                      ),
                      itemCount: movies.length,
                      itemBuilder: (context, index) {
                        final movie = movies[index];
                        return MoviePosterCard(
                          movie: movie,
                          width: double.infinity,
                          posterHeight: 220,
                          onTap: () => widget.onMovieTap(movie),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
