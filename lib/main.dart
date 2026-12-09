import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/sample_data.dart';
import 'models/cinebook_models.dart';
import 'screens/booking_confirmation_screen.dart';
import 'screens/booking_summary_screen.dart';
import 'screens/cinema_selection_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/movie_details_screen.dart';
import 'screens/my_tickets_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/seat_selection_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/ticket_details_screen.dart';
import 'theme/cinebook_theme.dart';
import 'widgets/cine_inputs.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: CineBookColors.surface,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const CineBookApp());
}

class CineBookApp extends StatelessWidget {
  const CineBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineBook',
      debugShowCheckedModeBanner: false,
      theme: CineBookTheme.darkTheme,
      home: const _CineBookRoot(),
    );
  }
}

class _CineBookRoot extends StatefulWidget {
  const _CineBookRoot();

  @override
  State<_CineBookRoot> createState() => _CineBookRootState();
}

class _CineBookRootState extends State<_CineBookRoot> {
  bool _showSplash = true;

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      return SplashScreen(
        onFinished: () {
          if (mounted) {
            setState(() => _showSplash = false);
          }
        },
      );
    }
    return const MainShell();
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentTab = 0;
  String _selectedLocation = SampleData.locations.first;
  final List<BookingTicket> _tickets = SampleData.initialTickets();

  void _openMovieDetails(Movie movie) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => MovieDetailsScreen(
          movie: movie,
          selectedLocation: _selectedLocation,
          onChooseCinema: (m, date, showtime) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => CinemaSelectionScreen(
                  movie: m,
                  selectedLocation: _selectedLocation,
                  selectedDate: date,
                  initialShowtime: showtime,
                  onContinue: (cinema, chosenTime) {
                    _openSeatSelection(m, cinema, date, chosenTime);
                  },
                ),
              ),
            );
          },
          onSelectSeats: (m, cinema, date, showtime) {
            _openSeatSelection(m, cinema, date, showtime);
          },
        ),
      ),
    );
  }

  void _openSeatSelection(
    Movie movie,
    Cinema cinema,
    String date,
    String showtime,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => SeatSelectionScreen(
          movie: movie,
          cinema: cinema,
          dateLabel: date,
          showtime: showtime,
          onContinue: (seats) {
            _openBookingSummary(movie, cinema, date, showtime, seats);
          },
        ),
      ),
    );
  }

  void _openBookingSummary(
    Movie movie,
    Cinema cinema,
    String date,
    String showtime,
    List<SeatItem> seats,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => BookingSummaryScreen(
          movie: movie,
          cinema: cinema,
          dateLabel: date,
          showtime: showtime,
          seats: seats,
          onEditSeats: () => Navigator.of(context).pop(),
          onConfirmBooking: (totalPrice) {
            final newTicket = BookingTicket(
              id: 'tkt_${DateTime.now().millisecondsSinceEpoch}',
              referenceNumber:
                  'CB-${100000 + (_tickets.length * 13579) % 899999}',
              movie: movie,
              cinema: cinema,
              dateLabel: date,
              showtime: showtime,
              seats: seats.map((s) => s.id).toList(),
              totalPrice: totalPrice,
              isUpcoming: true,
            );
            setState(() {
              _tickets.insert(0, newTicket);
            });
            _openBookingConfirmation(newTicket);
          },
        ),
      ),
    );
  }

  void _openBookingConfirmation(BookingTicket ticket) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (context) => BookingConfirmationScreen(
          ticket: ticket,
          onViewMyTickets: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
            setState(() => _currentTab = 2);
          },
          onBackToHome: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
            setState(() => _currentTab = 0);
          },
        ),
      ),
      (route) => route.isFirst,
    );
  }

  void _openTicketDetails(BookingTicket ticket) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => TicketDetailsScreen(ticket: ticket),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        selectedLocation: _selectedLocation,
        onLocationChanged: (loc) => setState(() => _selectedLocation = loc),
        onMovieTap: _openMovieDetails,
        onSearchTap: () => setState(() => _currentTab = 1),
        onSeeAllTap: () => setState(() => _currentTab = 1),
      ),
      ExploreScreen(
        onMovieTap: _openMovieDetails,
      ),
      MyTicketsScreen(
        tickets: _tickets,
        onViewTicket: _openTicketDetails,
        onExploreMovies: () => setState(() => _currentTab = 1),
      ),
      ProfileScreen(
        onMyTicketsTap: () => setState(() => _currentTab = 2),
      ),
    ];

    return Scaffold(
      backgroundColor: CineBookColors.background,
      body: IndexedStack(
        index: _currentTab,
        children: pages,
      ),
      bottomNavigationBar: CineBottomNavBar(
        currentIndex: _currentTab,
        onTap: (index) => setState(() => _currentTab = index),
      ),
    );
  }
}
