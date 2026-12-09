import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/booking_widgets.dart';

class SeatSelectionScreen extends StatefulWidget {
  final Movie movie;
  final Cinema cinema;
  final String dateLabel;
  final String showtime;
  final ValueChanged<List<SeatItem>> onContinue;

  const SeatSelectionScreen({
    super.key,
    required this.movie,
    required this.cinema,
    required this.dateLabel,
    required this.showtime,
    required this.onContinue,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  late final List<SeatItem> _allSeats = SampleData.generateSeatMap();
  final Set<String> _selectedIds = {'F4', 'F5'};

  List<SeatItem> get _selectedSeats =>
      _allSeats.where((s) => _selectedIds.contains(s.id)).toList();

  double get _totalPrice =>
      _selectedSeats.fold(0.0, (sum, s) => sum + s.price);

  void _toggleSeat(SeatItem seat) {
    setState(() {
      if (_selectedIds.contains(seat.id)) {
        _selectedIds.remove(seat.id);
      } else {
        _selectedIds.add(seat.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const rows = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

    return Scaffold(
      backgroundColor: CineBookColors.background,
      appBar: AppBar(
        title: const Text('Select Seats'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Compact movie info header
          Container(
            margin: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: CineBookColors.surface,
              borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
              border: Border.all(color: CineBookColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.movie.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: CineBookColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.cinema.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: CineBookColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: CineBookColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        widget.dateLabel,
                        style: const TextStyle(
                          color: CineBookColors.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        widget.showtime,
                        style: const TextStyle(
                          color: CineBookColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Curved screen with subtle glow
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: CineBookSpacing.lg),
            child: CinemaScreenArc(),
          ),

          const SizedBox(height: 20),

          // Seat map rows A-H with center aisle
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
              child: Column(
                children: [
                  ...rows.map((rowLabel) {
                    final rowSeats =
                        _allSeats.where((s) => s.row == rowLabel).toList();
                    final leftSeats = rowSeats.sublist(0, 4);
                    final rightSeats = rowSeats.sublist(4, 8);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 18,
                            child: Text(
                              rowLabel,
                              style: const TextStyle(
                                color: CineBookColors.textSecondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          ...leftSeats.map(
                            (seat) => Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 3),
                              child: SeatWidget(
                                seat: seat,
                                isSelected: _selectedIds.contains(seat.id),
                                onTap: () => _toggleSeat(seat),
                              ),
                            ),
                          ),
                          const SizedBox(width: 18), // Center aisle
                          ...rightSeats.map(
                            (seat) => Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 3),
                              child: SeatWidget(
                                seat: seat,
                                isSelected: _selectedIds.contains(seat.id),
                                onTap: () => _toggleSeat(seat),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          SizedBox(
                            width: 18,
                            child: Text(
                              rowLabel,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                color: CineBookColors.textSecondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  const SeatLegend(),
                  const SizedBox(height: 12),
                  const Text(
                    'Rows F–H are Premium Recliner Seats (\$21.50) • Rows A–E Standard (\$14.50)',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: CineBookColors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Fixed bottom price summary panel
          PriceSummaryPanel(
            selectedSeats: _selectedSeats,
            totalPrice: _totalPrice,
            buttonLabel: 'Continue',
            onContinue: _selectedSeats.isEmpty
                ? null
                : () => widget.onContinue(_selectedSeats),
          ),
        ],
      ),
    );
  }
}
