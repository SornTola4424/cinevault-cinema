import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';
import '../theme/cinebook_theme.dart';
import '../widgets/cine_buttons.dart';
import '../widgets/ticket_widgets.dart';

class TicketDetailsScreen extends StatelessWidget {
  final BookingTicket ticket;

  const TicketDetailsScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CineBookColors.background,
      appBar: AppBar(
        title: const Text('Ticket Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(CineBookSpacing.md),
          child: Column(
            children: [
              PerforatedTicketCard(ticket: ticket, showQr: true),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: CineSecondaryButton(
                      label: 'Share Ticket',
                      icon: Icons.share_rounded,
                      onPressed: () {
                        showCineToast(
                          context,
                          'Ticket ${ticket.referenceNumber} ready to share!',
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CinePrimaryButton(
                      label: 'Download Ticket',
                      icon: Icons.download_rounded,
                      onPressed: () {
                        showCineToast(
                          context,
                          'Digital pass saved to your device.',
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
