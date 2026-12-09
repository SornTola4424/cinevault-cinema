import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/cine_artwork.dart';
import '../widgets/cine_buttons.dart';
import '../widgets/ticket_widgets.dart';

class BookingSummaryScreen extends StatelessWidget {
  final Movie movie;
  final Cinema cinema;
  final String dateLabel;
  final String showtime;
  final List<SeatItem> seats;
  final VoidCallback onEditSeats;
  final ValueChanged<double> onConfirmBooking;

  const BookingSummaryScreen({
    super.key,
    required this.movie,
    required this.cinema,
    required this.dateLabel,
    required this.showtime,
    required this.seats,
    required this.onEditSeats,
    required this.onConfirmBooking,
  });

  @override
  Widget build(BuildContext context) {
    final subtotal = seats.fold<double>(0, (sum, s) => sum + s.price);
    const serviceFee = 3.50;
    final total = subtotal + serviceFee;

    return Scaffold(
      backgroundColor: CineBookColors.background,
      appBar: AppBar(
        title: const Text('Booking Summary'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(CineBookSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Movie poster & details card
                    Container(
                      padding: const EdgeInsets.all(CineBookSpacing.md),
                      decoration: BoxDecoration(
                        color: CineBookColors.surface,
                        borderRadius: BorderRadius.circular(
                          CineBookSpacing.radiusLg,
                        ),
                        border: Border.all(color: CineBookColors.border),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 82,
                            height: 116,
                            child: CineArtwork(
                              movie: movie,
                              borderRadius: BorderRadius.circular(
                                CineBookSpacing.radiusMd,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  movie.title,
                                  style: const TextStyle(
                                    color: CineBookColors.textPrimary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${movie.genresText} • ${movie.runtime}',
                                  style: const TextStyle(
                                    color: CineBookColors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on_rounded,
                                      size: 14,
                                      color: CineBookColors.primary,
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        cinema.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: CineBookColors.textPrimary,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  cinema.address,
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
                        ],
                      ),
                    ),

                    const SizedBox(height: CineBookSpacing.md),

                    // Small ticket illustration + session info
                    Container(
                      padding: const EdgeInsets.all(CineBookSpacing.md),
                      decoration: BoxDecoration(
                        color: CineBookColors.surface,
                        borderRadius: BorderRadius.circular(
                          CineBookSpacing.radiusLg,
                        ),
                        border: Border.all(color: CineBookColors.border),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: CineBookColors.primary.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.confirmation_num_rounded,
                                  color: CineBookColors.primary,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'E-Ticket Reservation',
                                      style: TextStyle(
                                        color: CineBookColors.textPrimary,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '$dateLabel at $showtime',
                                      style: const TextStyle(
                                        color: CineBookColors.textSecondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: onEditSeats,
                                child: const Text(
                                  'Edit Seats',
                                  style: TextStyle(
                                    color: CineBookColors.primary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 24, color: CineBookColors.border),
                          _SummaryRow(
                            label: 'Selected Seats',
                            value: seats.map((s) => s.id).join(', '),
                            highlight: true,
                          ),
                          const SizedBox(height: 10),
                          _SummaryRow(
                            label: 'Ticket Quantity',
                            value: '${seats.length} ${seats.length == 1 ? 'Ticket' : 'Tickets'}',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: CineBookSpacing.md),

                    // Itemized price breakdown
                    Container(
                      padding: const EdgeInsets.all(CineBookSpacing.md),
                      decoration: BoxDecoration(
                        color: CineBookColors.surface,
                        borderRadius: BorderRadius.circular(
                          CineBookSpacing.radiusLg,
                        ),
                        border: Border.all(color: CineBookColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Price Breakdown',
                            style: TextStyle(
                              color: CineBookColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ...seats.map(
                            (seat) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _SummaryRow(
                                label:
                                    'Seat ${seat.id} (${seat.isPremium ? 'Premium' : 'Standard'})',
                                value: '\$${seat.price.toStringAsFixed(2)}',
                              ),
                            ),
                          ),
                          const _SummaryRow(
                            label: 'Service Fee (Sample)',
                            value: '\$3.50',
                          ),
                          const Divider(height: 24, color: CineBookColors.border),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total Amount',
                                style: TextStyle(
                                  color: CineBookColors.textPrimary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '\$${total.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: CineBookColors.primary,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom actions
            Container(
              padding: const EdgeInsets.all(CineBookSpacing.md),
              decoration: const BoxDecoration(
                color: CineBookColors.surface,
                border: Border(top: BorderSide(color: CineBookColors.border)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CinePrimaryButton(
                    label: 'Confirm Booking',
                    onPressed: () async {
                      final confirmed = await showCineConfirmDialog(
                        context,
                        title: 'Confirm Reservation?',
                        message:
                            'Reserve ${seats.length} seat(s) for ${movie.title} at ${cinema.name}?',
                        confirmLabel: 'Confirm',
                      );
                      if (confirmed) {
                        onConfirmBooking(total);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  CineSecondaryButton(
                    label: 'Edit Seats',
                    onPressed: onEditSeats,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: CineBookColors.textSecondary,
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: highlight
                ? CineBookColors.seatPremium
                : CineBookColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
