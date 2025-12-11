import 'dart:async';

class Apartment {
  final int id;
  final String name;
  final String description;
  final double rating;
  final String imageUrl;
  final double price;

  Apartment({
    required this.id,
    required this.name,
    required this.description,
    required this.rating,
    required this.imageUrl,
    required this.price,
  });

  factory Apartment.fromJson(Map<String, dynamic> json) {
    return Apartment(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      rating: (json['rating'] as num).toDouble(),
      imageUrl: json['image_url'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }
}

class ApiService {
  final List<Apartment> mockApartments = [
    Apartment(id: 1, name: "Western Villas Apartment", description: "Al Jalaa Street, Mezzeh", rating: 4.9,
        imageUrl: "https://images.pexels.com/photos/106399/pexels-photo-106399.jpeg?auto=compress&cs=tinysrgb&w=800", price: 250.0),
    Apartment(id: 4, name: "Dummar Project Studio", description: "Island 15, Qudsiya Suburb", rating: 4.1,
        imageUrl: "https://images.pexels.com/photos/247786/pexels-photo-247786.jpeg?auto=compress&cs=tinysrgb&w=800", price: 95.0),
    Apartment(id: 2, name: "Qasioun View Flat", description: "Muhajreen, Abu Rummaneh", rating: 4.6,
        imageUrl: "https://images.pexels.com/photos/1396122/pexels-photo-1396122.jpeg?auto=compress&cs=tinysrgb&w=800", price: 180.0),
    Apartment(id: 3, name: "Old City House", description: "Bab Touma Quarter, Old Damascus", rating: 4.5,
        imageUrl: "https://images.pexels.com/photos/2082260/pexels-photo-2082260.jpeg?auto=compress&cs=tinysrgb&w=800", price: 110.0),
  ];

  Future<List<Apartment>> fetchApartments() async {

    await Future.delayed(const Duration(milliseconds: 800));

    final sortedList = List<Apartment>.from(mockApartments);
    sortedList.sort((a, b) => a.id.compareTo(b.id));

    return sortedList;
  }
}