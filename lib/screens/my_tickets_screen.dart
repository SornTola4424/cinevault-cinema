import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/ticket_widgets.dart';

class MyTicketsScreen extends StatefulWidget {
  final List<BookingTicket> tickets;
  final ValueChanged<BookingTicket> onViewTicket;
  final VoidCallback onExploreMovies;

  const MyTicketsScreen({
    super.key,
    required this.tickets,
    required this.onViewTicket,
    required this.onExploreMovies,
  });

  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  bool _showUpcoming = true;

  @override
  Widget build(BuildContext context) {
    final filtered = widget.tickets
        .where((t) => t.isUpcoming == _showUpcoming)
        .toList();

    return Scaffold(
      backgroundColor: CineBookColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(
                CineBookSpacing.md,
                CineBookSpacing.md,
                CineBookSpacing.md,
                CineBookSpacing.md,
              ),
              child: Text(
                'My Tickets',
                style: TextStyle(
                  color: CineBookColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
            ),

            // Segmented Tabs: Upcoming & Past
            Container(
              margin: const EdgeInsets.symmetric(horizontal: CineBookSpacing.md),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: CineBookColors.surface,
                borderRadius: BorderRadius.circular(CineBookSpacing.radiusMd),
                border: Border.all(color: CineBookColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _SegmentButton(
                      label: 'Upcoming',
                      isSelected: _showUpcoming,
                      onTap: () => setState(() => _showUpcoming = true),
                    ),
                  ),
                  Expanded(
                    child: _SegmentButton(
                      label: 'Past',
                      isSelected: !_showUpcoming,
                      onTap: () => setState(() => _showUpcoming = false),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: CineBookSpacing.md),

            Expanded(
              child: filtered.isEmpty
                  ? EmptyStateView(
                      icon: Icons.confirmation_num_outlined,
                      title: _showUpcoming
                          ? 'No upcoming tickets'
                          : 'No past bookings',
                      subtitle: _showUpcoming
                          ? 'Book a movie to see your digital passes right here.'
                          : 'Your completed cinema visits will appear here.',
                      actionLabel: 'Browse Movies',
                      onAction: widget.onExploreMovies,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        CineBookSpacing.md,
                        0,
                        CineBookSpacing.md,
                        CineBookSpacing.lg,
                      ),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final ticket = filtered[index];
                        return TicketCard(
                          ticket: ticket,
                          onViewTicket: () => widget.onViewTicket(ticket),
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

class _SegmentButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? CineBookColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? CineBookColors.textPrimary
                : CineBookColors.textSecondary,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
