import 'package:flutter/material.dart';

class Category {
  final String title;
  final Color color;
  final String imageUrl;

  Category({
    required this.title,
    required this.color,
    required this.imageUrl,
  });
}

final List<Category> categories = [
  // --- Core Fiction Genres ---
  Category(
    title: 'Fiction',
    color: Colors.blue[400]!,
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/mw8tE5xUzRT3q2ClxtXZHB9rxUYdJl0qu4G6yW2Z8LE.jpg',
  ),
  Category(
    title: 'Science Fiction',
    color: Colors.deepPurple[400]!,
    imageUrl: 'https://picsum.photos/seed/scifi_genre/400/600',
  ),
  Category(
    title: 'Fantasy',
    color: Colors.teal[400]!,
    imageUrl: 'https://picsum.photos/seed/fantasy_genre/400/600',
  ),
  Category(
    title: 'Mystery',
    color: Colors.blueGrey[600]!,
    imageUrl: 'https://picsum.photos/seed/mystery_genre/400/600',
  ),
  Category(
    title: 'Romance',
    color: Colors.pinkAccent[200]!,
    imageUrl: 'https://picsum.photos/seed/romance_genre/400/600',
  ),
  Category(
    title: 'Horror',
    color: Colors.grey[800]!,
    imageUrl: 'https://picsum.photos/seed/horror_genre/400/600',
  ),
  Category(
    title: 'Young Adult',
    color: Colors.cyan[400]!,
    imageUrl: 'https://picsum.photos/seed/ya_genre/400/600',
  ),

  // --- Core Non-Fiction Genres ---
  Category(
    title: 'Biography',
    color: Colors.red[400]!,
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/rat-r0dhxJu44bpSH-mozJ0wa-k7vLgtQ4U9UOipreU.jpg',
  ),
  Category(
    title: 'History',
    color: Colors.brown[400]!,
    imageUrl: 'https://picsum.photos/seed/history_genre/400/600',
  ),
  Category(
    title: 'Business',
    color: Colors.amber[700]!,
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/g0bsRO7BiDa3WOhGsfd-D-KG9Z_IxDRD2oW-0_XiSU.jpg',
  ),
  Category(
    title: 'Self-Help',
    color: Colors.indigo[300]!,
    imageUrl: 'https://picsum.photos/seed/selfhelp_genre/400/600',
  ),

  // --- Hobbies & Interests ---
  Category(
    title: 'Children',
    color: Colors.lightGreen[400]!,
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/98t4DwqUUkxv9MuJuGdzSY8LriOxQ-YNBFEB9ulw9EE.jpg',
  ),
  Category(
    title: 'Cookery',
    color: Colors.orange[400]!,
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/lBsvpd4kMqyGrEaMsIhtcwE-_M1_G6a5l1RwA6CifT8.jpg',
  ),
  Category(
    title: 'Art & Photography',
    color: Colors.purple[300]!,
    imageUrl: 'https://picsum.photos/seed/art_genre/400/600',
  ),
  Category(
    title: 'Travel',
    color: Colors.lightBlue[300]!,
    imageUrl: 'https://picsum.photos/seed/travel_genre/400/600',
  ),
  Category(
    title: 'Science & Nature',
    color: Colors.green[600]!,
    imageUrl: 'https://picsum.photos/seed/science_genre/400/600',
  ),

  // --- Niche ---
  Category(
    title: 'Graphic Novels',
    color: Colors.deepOrange[400]!,
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/X_TcUYTciGYsaMyuU41BNT7kHKRGVjvW9I21j4-2X_o.jpg',
  ),
];
