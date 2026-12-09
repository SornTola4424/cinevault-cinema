import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import 'cine_artwork.dart';

class TicketCard extends StatelessWidget {
  final BookingTicket ticket;
  final VoidCallback onViewTicket;

  const TicketCard({
    super.key,
    required this.ticket,
    required this.onViewTicket,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(CineBookSpacing.md),
      decoration: BoxDecoration(
        color: CineBookColors.surface,
        borderRadius: BorderRadius.circular(CineBookSpacing.radiusLg),
        border: Border.all(color: CineBookColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            height: 112,
            child: CineArtwork(
              movie: ticket.movie,
              borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        ticket.movie.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: CineBookColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: ticket.isUpcoming
                            ? CineBookColors.primary.withValues(alpha: 0.18)
                            : CineBookColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        ticket.referenceNumber,
                        style: TextStyle(
                          color: ticket.isUpcoming
                              ? CineBookColors.primary
                              : CineBookColors.textSecondary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  ticket.cinema.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: CineBookColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${ticket.dateLabel} • ${ticket.showtime}',
                  style: const TextStyle(
                    color: CineBookColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Seats: ${ticket.seats.join(', ')}',
                      style: const TextStyle(
                        color: CineBookColors.seatPremium,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: onViewTicket,
                      child: const Row(
                        children: [
                          Text(
                            'View Ticket',
                            style: TextStyle(
                              color: CineBookColors.primary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: CineBookColors.primary,
                            size: 12,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Perforated digital movie ticket used on Confirmation & Ticket Details screens.
class PerforatedTicketCard extends StatelessWidget {
  final BookingTicket ticket;
  final bool showQr;

  const PerforatedTicketCard({
    super.key,
    required this.ticket,
    this.showQr = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CineBookColors.surface,
        borderRadius: BorderRadius.circular(CineBookSpacing.radiusXl),
        border: Border.all(color: CineBookColors.border),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(CineBookSpacing.md),
            child: Row(
              children: [
                SizedBox(
                  width: 72,
                  height: 100,
                  child: CineArtwork(
                    movie: ticket.movie,
                    borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticket.movie.title,
                        style: const TextStyle(
                          color: CineBookColors.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${ticket.movie.genresText} • ${ticket.movie.runtime}',
                        style: const TextStyle(
                          color: CineBookColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: CineBookColors.primary.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'REF: ${ticket.referenceNumber}',
                          style: const TextStyle(
                            color: CineBookColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Perforated divider with side cutouts
          SizedBox(
            height: 24,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final dashCount = (constraints.maxWidth / 10).floor();
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          dashCount,
                          (_) => Container(
                            width: 5,
                            height: 1.5,
                            color: CineBookColors.border,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  left: -12,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: CineBookColors.background,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  right: -12,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: CineBookColors.background,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(CineBookSpacing.md),
            child: Column(
              children: [
                _TicketDetailRow(label: 'Cinema', value: ticket.cinema.name),
                const SizedBox(height: 10),
                _TicketDetailRow(label: 'Address', value: ticket.cinema.address),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _TicketDetailCol(label: 'Date', value: ticket.dateLabel),
                    ),
                    Expanded(
                      child: _TicketDetailCol(label: 'Showtime', value: ticket.showtime),
                    ),
                    Expanded(
                      child: _TicketDetailCol(
                        label: 'Seats',
                        value: ticket.seats.join(', '),
                        highlight: true,
                      ),
                    ),
                  ],
                ),
                if (showQr) ...[
                  const SizedBox(height: 20),
                  const QrCodePlaceholder(),
                  const SizedBox(height: 8),
                  const Text(
                    'Scan this pass at the cinema entrance',
                    style: TextStyle(
                      color: CineBookColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _TicketDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 72,
          child: Text(
            label,
            style: const TextStyle(color: CineBookColors.textSecondary, fontSize: 12),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: CineBookColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _TicketDetailCol extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _TicketDetailCol({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: CineBookColors.textSecondary, fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: highlight ? CineBookColors.seatPremium : CineBookColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class QrCodePlaceholder extends StatelessWidget {
  final double size;

  const QrCodePlaceholder({super.key, this.size = 132});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
      ),
      child: CustomPaint(painter: _QrPainter()),
    );
  }
}

class _QrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = CineBookColors.background;
    const grid = 11;
    final cell = size.width / grid;

    // Corner finder patterns
    void drawFinder(int gx, int gy) {
      canvas.drawRect(
        Rect.fromLTWH(gx * cell, gy * cell, cell * 3, cell * 3),
        paint,
      );
      canvas.drawRect(
        Rect.fromLTWH((gx + 0.6) * cell, (gy + 0.6) * cell, cell * 1.8, cell * 1.8),
        Paint()..color = Colors.white,
      );
      canvas.drawRect(
        Rect.fromLTWH((gx + 1) * cell, (gy + 1) * cell, cell, cell),
        paint,
      );
    }

    drawFinder(0, 0);
    drawFinder(grid - 3, 0);
    drawFinder(0, grid - 3);

    // Deterministic data modules
    const pattern = [
      [4, 0], [6, 0], [5, 1], [7, 1], [4, 2], [6, 2],
      [0, 4], [2, 4], [4, 4], [5, 4], [7, 4], [9, 4],
      [1, 5], [3, 5], [6, 5], [8, 5], [10, 5],
      [0, 6], [2, 6], [4, 6], [7, 6], [9, 6],
      [4, 7], [5, 7], [8, 7], [10, 7],
      [4, 8], [6, 8], [8, 8], [9, 8],
      [5, 9], [7, 9], [10, 9],
      [4, 10], [6, 10], [8, 10], [9, 10],
    ];
    for (final p in pattern) {
      canvas.drawRect(
        Rect.fromLTWH(p[0] * cell, p[1] * cell, cell * 0.88, cell * 0.88),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class EmptyStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(CineBookSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: CineBookColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: CineBookColors.border),
              ),
              child: Icon(icon, size: 38, color: CineBookColors.primary),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 20),
              TextButton(
                onPressed: onAction,
                child: Text(
                  actionLabel!,
                  style: const TextStyle(
                    color: CineBookColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

void showCineToast(BuildContext context, String message, {bool isError = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: CineBookColors.surfaceElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
          side: BorderSide(
            color: isError ? CineBookColors.primary : CineBookColors.border,
          ),
        ),
        content: Row(
          children: [
            Icon(
              isError ? Icons.info_outline_rounded : Icons.check_circle_rounded,
              color: isError ? CineBookColors.primary : CineBookColors.success,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: CineBookColors.textPrimary, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
}

Future<bool> showCineConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: CineBookColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CineBookSpacing.radiusLg),
        side: const BorderSide(color: CineBookColors.border),
      ),
      title: Text(title, style: const TextStyle(color: CineBookColors.textPrimary)),
      content: Text(message, style: const TextStyle(color: CineBookColors.textSecondary)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text(
            'Cancel',
            style: TextStyle(color: CineBookColors.textSecondary),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: ElevatedButton.styleFrom(
            backgroundColor: CineBookColors.primary,
            foregroundColor: CineBookColors.textPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(CineBookSpacing.radiusSm),
            ),
          ),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
