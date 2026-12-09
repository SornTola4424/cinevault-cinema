import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import 'cine_buttons.dart';

class CinemaCard extends StatelessWidget {
  final Cinema cinema;
  final bool isSelected;
  final VoidCallback onTap;
  final String? selectedShowtime;
  final ValueChanged<String>? onShowtimeTap;

  const CinemaCard({
    super.key,
    required this.cinema,
    required this.isSelected,
    required this.onTap,
    this.selectedShowtime,
    this.onShowtimeTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(CineBookSpacing.md),
        decoration: BoxDecoration(
          color: CineBookColors.surface,
          borderRadius: BorderRadius.circular(CineBookSpacing.radiusLg),
          border: Border.all(
            color: isSelected ? CineBookColors.primary : CineBookColors.border,
            width: isSelected ? 1.8 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: CineBookColors.primary.withValues(alpha: 0.16),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mini map-preview illustration
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: CineBookColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
                    border: Border.all(color: CineBookColors.border),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(56, 56),
                        painter: _MiniMapPainter(),
                      ),
                      Icon(
                        Icons.location_on_rounded,
                        color: isSelected
                            ? CineBookColors.primary
                            : CineBookColors.textPrimary,
                        size: 22,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              cinema.name,
                              style: const TextStyle(
                                color: CineBookColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: CineBookColors.surfaceElevated,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              cinema.distance,
                              style: const TextStyle(
                                color: CineBookColors.textSecondary,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        cinema.address,
                        style: const TextStyle(
                          color: CineBookColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        cinema.experienceTag,
                        style: const TextStyle(
                          color: CineBookColors.seatPremium,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: cinema.showtimes.map((time) {
                final active = isSelected && selectedShowtime == time;
                return GestureDetector(
                  onTap: () {
                    onTap();
                    onShowtimeTap?.call(time);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: active
                          ? CineBookColors.primary
                          : CineBookColors.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: active ? CineBookColors.primary : CineBookColors.border,
                      ),
                    ),
                    child: Text(
                      time,
                      style: TextStyle(
                        color: active
                            ? CineBookColors.textPrimary
                            : CineBookColors.textSecondary,
                        fontSize: 12,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = CineBookColors.border
      ..strokeWidth = 1.0;
    canvas.drawLine(Offset(0, size.height * 0.35), Offset(size.width, size.height * 0.25), paint);
    canvas.drawLine(Offset(0, size.height * 0.72), Offset(size.width, size.height * 0.65), paint);
    canvas.drawLine(Offset(size.width * 0.3, 0), Offset(size.width * 0.38, size.height), paint);
    canvas.drawLine(Offset(size.width * 0.7, 0), Offset(size.width * 0.62, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DateSelector extends StatelessWidget {
  final List<String> dates;
  final String selectedDate;
  final ValueChanged<String> onSelected;

  const DateSelector({
    super.key,
    required this.dates,
    required this.selectedDate,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
        itemCount: dates.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final date = dates[index];
          final parts = date.split(', ');
          final dayName = parts.first;
          final dayNum = parts.length > 1 ? parts[1] : '';
          final isSelected = date == selectedDate;

          return GestureDetector(
            onTap: () => onSelected(date),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 72,
              decoration: BoxDecoration(
                color: isSelected ? CineBookColors.primary : CineBookColors.surface,
                borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
                border: Border.all(
                  color: isSelected ? CineBookColors.primary : CineBookColors.border,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    dayName,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white.withValues(alpha: 0.9)
                          : CineBookColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dayNum,
                    style: TextStyle(
                      color: CineBookColors.textPrimary,
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ShowtimeSelector extends StatelessWidget {
  final List<String> showtimes;
  final String selectedShowtime;
  final ValueChanged<String> onSelected;

  const ShowtimeSelector({
    super.key,
    required this.showtimes,
    required this.selectedShowtime,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: showtimes.map((time) {
          final isSelected = time == selectedShowtime;
          return GestureDetector(
            onTap: () => onSelected(time),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? CineBookColors.primary : CineBookColors.surface,
                borderRadius: BorderRadius.circular(CineBookSpacing.radiusSm),
                border: Border.all(
                  color: isSelected ? CineBookColors.primary : CineBookColors.border,
                ),
              ),
              child: Text(
                time,
                style: TextStyle(
                  color: isSelected
                      ? CineBookColors.textPrimary
                      : CineBookColors.textSecondary,
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class CinemaScreenArc extends StatelessWidget {
  const CinemaScreenArc({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 34,
          width: double.infinity,
          child: CustomPaint(painter: _ScreenArcPainter()),
        ),
        const SizedBox(height: 4),
        const Text(
          'SCREEN',
          style: TextStyle(
            color: CineBookColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 3.0,
          ),
        ),
      ],
    );
  }
}

class _ScreenArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.08, size.height * 0.85)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.05,
        size.width * 0.92,
        size.height * 0.85,
      );

    final glowPaint = Paint()
      ..color = CineBookColors.primary.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawPath(path, glowPaint);

    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SeatWidget extends StatelessWidget {
  final SeatItem seat;
  final bool isSelected;
  final VoidCallback? onTap;

  const SeatWidget({
    super.key,
    required this.seat,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color fillColor;
    Color borderColor;
    Color textColor;

    if (seat.isOccupied) {
      fillColor = CineBookColors.seatOccupied.withValues(alpha: 0.35);
      borderColor = CineBookColors.seatOccupied;
      textColor = CineBookColors.textSecondary;
    } else if (isSelected) {
      fillColor = CineBookColors.seatSelected;
      borderColor = CineBookColors.seatSelected;
      textColor = CineBookColors.textPrimary;
    } else if (seat.isPremium) {
      fillColor = CineBookColors.seatPremium.withValues(alpha: 0.16);
      borderColor = CineBookColors.seatPremium;
      textColor = CineBookColors.seatPremium;
    } else {
      fillColor = CineBookColors.seatAvailable;
      borderColor = CineBookColors.seatAvailable;
      textColor = CineBookColors.textSecondary;
    }

    return GestureDetector(
      onTap: seat.isOccupied ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: borderColor, width: 1.2),
        ),
        child: seat.isOccupied
            ? Icon(Icons.close_rounded, size: 14, color: textColor)
            : Text(
                '${seat.number}',
                style: TextStyle(
                  color: textColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}

class SeatLegend extends StatelessWidget {
  const SeatLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      runSpacing: 8,
      children: const [
        _LegendItem(color: CineBookColors.seatAvailable, label: 'Available'),
        _LegendItem(color: CineBookColors.seatSelected, label: 'Selected'),
        _LegendItem(color: CineBookColors.seatOccupied, label: 'Occupied', isOccupied: true),
        _LegendItem(color: CineBookColors.seatPremium, label: 'Premium', isOutlined: true),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final bool isOutlined;
  final bool isOccupied;

  const _LegendItem({
    required this.color,
    required this.label,
    this.isOutlined = false,
    this.isOccupied = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: isOccupied
                ? color.withValues(alpha: 0.35)
                : (isOutlined ? color.withValues(alpha: 0.18) : color),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: color, width: 1.2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: CineBookColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class PriceSummaryPanel extends StatelessWidget {
  final List<SeatItem> selectedSeats;
  final double totalPrice;
  final String buttonLabel;
  final VoidCallback? onContinue;

  const PriceSummaryPanel({
    super.key,
    required this.selectedSeats,
    required this.totalPrice,
    this.buttonLabel = 'Continue',
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final seatNames = selectedSeats.isEmpty
        ? 'No seats selected'
        : selectedSeats.map((s) => s.id).join(', ');

    return Container(
      padding: const EdgeInsets.fromLTRB(
        CineBookSpacing.md,
        CineBookSpacing.md,
        CineBookSpacing.md,
        CineBookSpacing.md,
      ),
      decoration: const BoxDecoration(
        color: CineBookColors.surface,
        border: Border(top: BorderSide(color: CineBookColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    seatNames,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: CineBookColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '\$${totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: CineBookColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 160,
              child: CinePrimaryButton(
                label: buttonLabel,
                onPressed: onContinue,
                height: 48,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
