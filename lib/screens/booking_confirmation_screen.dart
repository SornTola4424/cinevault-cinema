import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/cine_buttons.dart';
import '../widgets/ticket_widgets.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final BookingTicket ticket;
  final VoidCallback onViewMyTickets;
  final VoidCallback onBackToHome;

  const BookingConfirmationScreen({
    super.key,
    required this.ticket,
    required this.onViewMyTickets,
    required this.onBackToHome,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CineBookColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(CineBookSpacing.md),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: CineBookColors.success.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CineBookColors.success.withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: CineBookColors.success,
                  size: 42,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Booking Confirmed!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: CineBookColors.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Your movie experience awaits.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: CineBookColors.textSecondary,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 24),
              PerforatedTicketCard(ticket: ticket, showQr: true),
              const SizedBox(height: 24),
              CinePrimaryButton(
                label: 'View My Tickets',
                icon: Icons.confirmation_num_rounded,
                onPressed: onViewMyTickets,
              ),
              const SizedBox(height: 12),
              CineSecondaryButton(
                label: 'Back to Home',
                onPressed: onBackToHome,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
