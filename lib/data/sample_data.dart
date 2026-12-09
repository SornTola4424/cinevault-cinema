import 'package:flutter/material.dart';
import '../models/cinebook_models.dart';

class SampleData {
  SampleData._();

  static const List<String> locations = [
    'New York, NY',
    'Los Angeles, CA',
    'San Francisco, CA',
    'Chicago, IL',
    'Austin, TX',
  ];

  static const List<String> genres = [
    'All',
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  static const List<String> dates = [
    'Fri, Dec 6',
    'Sat, Dec 7',
    'Sun, Dec 8',
    'Mon, Dec 9',
    'Tue, Dec 10',
  ];

  static const List<String> showtimes = [
    '11:30 AM',
    '02:15 PM',
    '05:00 PM',
    '07:45 PM',
    '10:30 PM',
  ];

  static const List<Movie> movies = [
    Movie(
      id: 'interstellar',
      title: 'Interstellar',
      genres: ['Sci-Fi', 'Drama'],
      rating: 8.7,
      runtime: '2h 49m',
      releaseDate: 'Nov 7, 2014',
      synopsis:
          'When Earth becomes uninhabitable in the future, a farmer and ex-NASA pilot is tasked to pilot a spacecraft, along with a team of researchers, to find a new planet for humans.',
      director: 'Christopher Nolan',
      posterUrl: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      backdropUrl: 'https://image.tmdb.org/t/p/w780/xJHokMbljvjADYdit5fK5VQsXEG.jpg',
      artworkPalette: [Color(0xFF1A233A), Color(0xFF0E111B), Color(0xFF6B3D1E)],
      isFeatured: true,
      isNowShowing: true,
      isPopular: true,
      cast: [
        CastMember(
          name: 'Matthew McConaughey',
          role: 'Cooper',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/sY2mwpafcwqyYS1sOySu1MENDse.jpg',
          accentColor: Color(0xFFE50914),
        ),
        CastMember(
          name: 'Anne Hathaway',
          role: 'Brand',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/tLelKoPNiyJCSEtQTz1FGv4TLGc.jpg',
          accentColor: Color(0xFFF5C451),
        ),
        CastMember(
          name: 'Jessica Chastain',
          role: 'Murph',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/lodMzLoyuf4V5xF0b2iY2L1M3pE.jpg',
          accentColor: Color(0xFF60A5FA),
        ),
        CastMember(
          name: 'Michael Caine',
          role: 'Prof. Brand',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/bVZRMlpjTAO2pJK6v90buFgVbSW.jpg',
          accentColor: Color(0xFFA78BFA),
        ),
      ],
    ),
    Movie(
      id: 'dune',
      title: 'Dune: Part Two',
      genres: ['Sci-Fi', 'Action'],
      rating: 8.6,
      runtime: '2h 46m',
      releaseDate: 'Mar 1, 2024',
      synopsis:
          'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family, facing a choice between love and the fate of the universe.',
      director: 'Denis Villeneuve',
      posterUrl: 'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
      backdropUrl: 'https://image.tmdb.org/t/p/w780/xOMo8BRK7PfcJv9JCnx7s5hj0PX.jpg',
      artworkPalette: [Color(0xFF4A2511), Color(0xFF1F1209), Color(0xFFC27D38)],
      isNowShowing: true,
      isPopular: true,
      cast: [
        CastMember(
          name: 'Timothée Chalamet',
          role: 'Paul Atreides',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/BE2sdjpgsa2rNTFa66f7upkaOP.jpg',
          accentColor: Color(0xFFF5C451),
        ),
        CastMember(
          name: 'Zendaya',
          role: 'Chani',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/3WdOloHpjtjL96uVOhFRRCcYSwq.jpg',
          accentColor: Color(0xFFE50914),
        ),
        CastMember(
          name: 'Rebecca Ferguson',
          role: 'Lady Jessica',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/lJloTOheuQSirSLXNA3JHsrMNfH.jpg',
          accentColor: Color(0xFF38BDF8),
        ),
      ],
    ),
    Movie(
      id: 'batman',
      title: 'The Batman',
      genres: ['Action', 'Drama'],
      rating: 7.9,
      runtime: '2h 56m',
      releaseDate: 'Mar 4, 2022',
      synopsis:
          'When a sadistic serial killer begins murdering key political figures in Gotham, Batman is forced to investigate the city\'s hidden corruption and question his family\'s involvement.',
      director: 'Matt Reeves',
      posterUrl: 'https://image.tmdb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg',
      backdropUrl: 'https://image.tmdb.org/t/p/w780/b0PlSFdDwbyK0cf5RxwDpaOJQvQ.jpg',
      artworkPalette: [Color(0xFF4B0A0D), Color(0xFF14090B), Color(0xFFE50914)],
      isNowShowing: true,
      isPopular: true,
      cast: [
        CastMember(
          name: 'Robert Pattinson',
          role: 'Bruce Wayne',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/6RVxNI11131k3m8H6w9B277Q29B.jpg',
          accentColor: Color(0xFFE50914),
        ),
        CastMember(
          name: 'Zoë Kravitz',
          role: 'Selina Kyle',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/ti6X8h53r0z08g1jK681B93k0Q2.jpg',
          accentColor: Color(0xFFF5C451),
        ),
      ],
    ),
    Movie(
      id: 'inception',
      title: 'Inception',
      genres: ['Sci-Fi', 'Action'],
      rating: 8.8,
      runtime: '2h 28m',
      releaseDate: 'Jul 16, 2010',
      synopsis:
          'A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.',
      director: 'Christopher Nolan',
      posterUrl: 'https://image.tmdb.org/t/p/w500/ljsZTbVsrQSqZgWeep2B1QiDKuh.jpg',
      backdropUrl: 'https://image.tmdb.org/t/p/w780/8ZTVqvKDQ8emSGUEMjsS4yHAwrp.jpg',
      artworkPalette: [Color(0xFF1B2B3A), Color(0xFF0D141C), Color(0xFF3B82F6)],
      isNowShowing: true,
      isPopular: false,
      cast: [
        CastMember(
          name: 'Leonardo DiCaprio',
          role: 'Cobb',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/wo2hJpn04vbtmh0B9utCFdsQhxM.jpg',
          accentColor: Color(0xFF38BDF8),
        ),
        CastMember(
          name: 'Joseph Gordon-Levitt',
          role: 'Arthur',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/z2FA8js799xqtfiFjBTicFYdfk.jpg',
          accentColor: Color(0xFFF5C451),
        ),
      ],
    ),
    Movie(
      id: 'avatar',
      title: 'Avatar: The Way of Water',
      genres: ['Sci-Fi', 'Action'],
      rating: 7.7,
      runtime: '3h 12m',
      releaseDate: 'Dec 16, 2022',
      synopsis:
          'Jake Sully lives with his newfound family formed on the extrasolar moon Pandora. Once a familiar threat returns to finish what was previously started, Jake must work with Neytiri.',
      director: 'James Cameron',
      posterUrl: 'https://image.tmdb.org/t/p/w500/t6HIqrRAclMCA60NsSmeqe9RmNV.jpg',
      backdropUrl: 'https://image.tmdb.org/t/p/w780/s16H6tpK2utvwDtzZ8Qy4qm5Emw.jpg',
      artworkPalette: [Color(0xFF0A3242), Color(0xFF07161E), Color(0xFF06B6D4)],
      isNowShowing: false,
      isComingSoon: true,
      isPopular: true,
      cast: [
        CastMember(
          name: 'Sam Worthington',
          role: 'Jake Sully',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/blKKsHlJIL9PmUQZB8f3YmMBW5Y.jpg',
          accentColor: Color(0xFF06B6D4),
        ),
        CastMember(
          name: 'Zoe Saldaña',
          role: 'Neytiri',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/iOVbUH20il632nj2v01NCtYYeSg.jpg',
          accentColor: Color(0xFF38BDF8),
        ),
      ],
    ),
    Movie(
      id: 'nosferatu',
      title: 'Nosferatu',
      genres: ['Horror', 'Drama'],
      rating: 7.8,
      runtime: '2h 12m',
      releaseDate: 'Dec 25, 2024',
      synopsis:
          'A gothic tale of obsession between a haunted young woman and the terrifying vampire infatuated with her, causing untold horror in its wake.',
      director: 'Robert Eggers',
      posterUrl: 'https://image.tmdb.org/t/p/w500/5qGIxdEO841C0tdY8vOdLoRVrr0.jpg',
      backdropUrl: 'https://image.tmdb.org/t/p/w780/uWOJbarUXfVf6B4o0368dhggIP6.jpg',
      artworkPalette: [Color(0xFF2B1B2E), Color(0xFF110C14), Color(0xFF9333EA)],
      isNowShowing: false,
      isComingSoon: true,
      cast: [
        CastMember(
          name: 'Lily-Rose Depp',
          role: 'Ellen Hutter',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/p27vT8hP4M6hI824M14pL8n4zQ1.jpg',
          accentColor: Color(0xFFA855F7),
        ),
      ],
    ),
    Movie(
      id: 'grand_budapest',
      title: 'The Grand Budapest',
      genres: ['Comedy', 'Drama'],
      rating: 8.1,
      runtime: '1h 39m',
      releaseDate: 'Mar 28, 2014',
      synopsis:
          'A writer encounters the owner of an aging high-class hotel, who tells him of his early years serving as a lobby boy in the hotel\'s glorious years under an exceptional concierge.',
      director: 'Wes Anderson',
      posterUrl: 'https://image.tmdb.org/t/p/w500/eWdyYQreja6JGCzqHWXpWHDrrPo.jpg',
      backdropUrl: 'https://image.tmdb.org/t/p/w780/nX5XotM9yprCKarRH4fzOq1VM1J.jpg',
      artworkPalette: [Color(0xFF4A1E35), Color(0xFF1B0D14), Color(0xFFEC4899)],
      isNowShowing: true,
      isComingSoon: true,
      cast: [
        CastMember(
          name: 'Ralph Fiennes',
          role: 'M. Gustave',
          avatarUrl: 'https://image.tmdb.org/t/p/w185/tJr9GcmGNHhLVVEH3i7QYB4p1sQ.jpg',
          accentColor: Color(0xFFEC4899),
        ),
      ],
    ),
  ];

  static const List<Cinema> cinemas = [
    Cinema(
      id: 'amc_lincoln',
      name: 'AMC Lincoln Square IMAX',
      address: '1998 Broadway, New York, NY',
      distance: '1.2 km',
      showtimes: ['11:30 AM', '02:15 PM', '05:00 PM', '07:45 PM', '10:30 PM'],
      experienceTag: 'IMAX Laser • Dolby Atmos',
    ),
    Cinema(
      id: 'alamo_manhattan',
      name: 'Alamo Drafthouse Cinema',
      address: '28 Liberty St, Lower Manhattan, NY',
      distance: '2.8 km',
      showtimes: ['12:00 PM', '03:30 PM', '06:45 PM', '09:30 PM'],
      experienceTag: 'Dine-In • 4K Laser',
    ),
    Cinema(
      id: 'regal_union',
      name: 'Regal Union Square RPX',
      address: '850 Broadway, New York, NY',
      distance: '3.4 km',
      showtimes: ['01:15 PM', '04:30 PM', '07:15 PM', '10:00 PM'],
      experienceTag: 'RPX • Recliner Seats',
    ),
    Cinema(
      id: 'angelika_film',
      name: 'Angelika Film Center',
      address: '18 W Houston St, SoHo, NY',
      distance: '4.1 km',
      showtimes: ['11:00 AM', '02:00 PM', '05:30 PM', '08:45 PM'],
      experienceTag: 'Boutique • Dolby Digital',
    ),
  ];

  static List<SeatItem> generateSeatMap() {
    const rows = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];
    const occupiedIds = {
      'A3', 'A4',
      'B5', 'B6',
      'C4', 'C5', 'C6',
      'D2', 'D7',
      'E4', 'E5', 'E6',
      'F1', 'F8',
      'G3', 'G4',
    };

    final seats = <SeatItem>[];
    for (final row in rows) {
      final isPremium = row == 'F' || row == 'G' || row == 'H';
      final price = isPremium ? 21.50 : 14.50;
      for (int num = 1; num <= 8; num++) {
        final id = '$row$num';
        seats.add(
          SeatItem(
            id: id,
            row: row,
            number: num,
            isPremium: isPremium,
            isOccupied: occupiedIds.contains(id),
            price: price,
          ),
        );
      }
    }
    return seats;
  }

  static List<BookingTicket> initialTickets() {
    return [
      BookingTicket(
        id: 'tkt_1',
        referenceNumber: 'CB-849201',
        movie: movies[0], // Interstellar
        cinema: cinemas[0],
        dateLabel: 'Sat, Dec 7',
        showtime: '07:45 PM',
        seats: const ['F4', 'F5'],
        totalPrice: 46.50,
        isUpcoming: true,
      ),
      BookingTicket(
        id: 'tkt_2',
        referenceNumber: 'CB-731904',
        movie: movies[2], // The Batman
        cinema: cinemas[1],
        dateLabel: 'Sun, Nov 17',
        showtime: '06:45 PM',
        seats: const ['D5', 'D6'],
        totalPrice: 32.50,
        isUpcoming: false,
      ),
    ];
  }
}
