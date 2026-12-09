import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/booking_widgets.dart';
import '../widgets/cine_buttons.dart';
import '../widgets/cine_inputs.dart';

class CinemaSelectionScreen extends StatefulWidget {
  final Movie movie;
  final String selectedLocation;
  final String selectedDate;
  final String initialShowtime;
  final void Function(Cinema cinema, String showtime) onContinue;

  const CinemaSelectionScreen({
    super.key,
    required this.movie,
    required this.selectedLocation,
    required this.selectedDate,
    required this.initialShowtime,
    required this.onContinue,
  });

  @override
  State<CinemaSelectionScreen> createState() => _CinemaSelectionScreenState();
}

class _CinemaSelectionScreenState extends State<CinemaSelectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  late String _location = widget.selectedLocation;
  Cinema _selectedCinema = SampleData.cinemas.first;
  late String _selectedShowtime = widget.initialShowtime;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Cinema> get _filteredCinemas {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) return SampleData.cinemas;
    return SampleData.cinemas
        .where(
          (c) =>
              c.name.toLowerCase().contains(q) ||
              c.address.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final cinemas = _filteredCinemas;

    return Scaffold(
      backgroundColor: CineBookColors.background,
      appBar: AppBar(
        title: const Text('Choose Your Cinema'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _location,
                dropdownColor: CineBookColors.surface,
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: CineBookColors.primary,
                ),
                style: const TextStyle(
                  color: CineBookColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                items: SampleData.locations
                    .map(
                      (loc) => DropdownMenuItem(
                        value: loc,
                        child: Text(loc.split(',').first),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _location = val);
                },
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              CineBookSpacing.md,
              CineBookSpacing.sm,
              CineBookSpacing.md,
              CineBookSpacing.md,
            ),
            child: CineSearchField(
              controller: _searchController,
              hintText: 'Search cinemas or neighborhood...',
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                CineBookSpacing.md,
                0,
                CineBookSpacing.md,
                CineBookSpacing.lg,
              ),
              itemCount: cinemas.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final cinema = cinemas[index];
                final isSelected = cinema.id == _selectedCinema.id;
                return CinemaCard(
                  cinema: cinema,
                  isSelected: isSelected,
                  selectedShowtime: _selectedShowtime,
                  onTap: () {
                    setState(() {
                      _selectedCinema = cinema;
                      if (!cinema.showtimes.contains(_selectedShowtime)) {
                        _selectedShowtime = cinema.showtimes.first;
                      }
                    });
                  },
                  onShowtimeTap: (time) {
                    setState(() {
                      _selectedCinema = cinema;
                      _selectedShowtime = time;
                    });
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(CineBookSpacing.md),
            decoration: const BoxDecoration(
              color: CineBookColors.surface,
              border: Border(top: BorderSide(color: CineBookColors.border)),
            ),
            child: SafeArea(
              top: false,
              child: CinePrimaryButton(
                label: 'Continue',
                onPressed: () =>
                    widget.onContinue(_selectedCinema, _selectedShowtime),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
