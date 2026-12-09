import 'package:flutter/material.dart';

class CastMember {
  final String name;
  final String role;
  final String avatarUrl;
  final Color accentColor;

  const CastMember({
    required this.name,
    required this.role,
    required this.avatarUrl,
    required this.accentColor,
  });
}

class Movie {
  final String id;
  final String title;
  final List<String> genres;
  final double rating;
  final String runtime;
  final String releaseDate;
  final String synopsis;
  final String director;
  final String posterUrl;
  final String backdropUrl;
  final List<Color> artworkPalette;
  final bool isFeatured;
  final bool isNowShowing;
  final bool isComingSoon;
  final bool isPopular;
  final List<CastMember> cast;

  const Movie({
    required this.id,
    required this.title,
    required this.genres,
    required this.rating,
    required this.runtime,
    required this.releaseDate,
    required this.synopsis,
    required this.director,
    required this.posterUrl,
    required this.backdropUrl,
    required this.artworkPalette,
    this.isFeatured = false,
    this.isNowShowing = true,
    this.isComingSoon = false,
    this.isPopular = false,
    this.cast = const [],
  });

  String get primaryGenre => genres.isNotEmpty ? genres.first : 'Cinema';
  String get genresText => genres.join(' • ');
}

class Cinema {
  final String id;
  final String name;
  final String address;
  final String distance;
  final List<String> showtimes;
  final String experienceTag;

  const Cinema({
    required this.id,
    required this.name,
    required this.address,
    required this.distance,
    required this.showtimes,
    this.experienceTag = 'IMAX • Dolby Atmos',
  });
}

enum SeatStatus {
  available,
  selected,
  occupied,
  premium,
}

class SeatItem {
  final String id;
  final String row;
  final int number;
  final bool isPremium;
  final bool isOccupied;
  final double price;

  const SeatItem({
    required this.id,
    required this.row,
    required this.number,
    this.isPremium = false,
    this.isOccupied = false,
    this.price = 14.50,
  });
}

class BookingTicket {
  final String id;
  final String referenceNumber;
  final Movie movie;
  final Cinema cinema;
  final String dateLabel;
  final String showtime;
  final List<String> seats;
  final double totalPrice;
  final bool isUpcoming;

  const BookingTicket({
    required this.id,
    required this.referenceNumber,
    required this.movie,
    required this.cinema,
    required this.dateLabel,
    required this.showtime,
    required this.seats,
    required this.totalPrice,
    this.isUpcoming = true,
  });
}
