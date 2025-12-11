import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
    Apartment(id: 2, name: "Qasioun View Flat", description: "Muhajreen, Abu Rummaneh", rating: 4.6,
        imageUrl: "https://images.pexels.com/photos/1396122/pexels-photo-1396122.jpeg?auto=compress&cs=tinysrgb&w=800", price: 180.0),
    Apartment(id: 3, name: "Old City House", description: "Bab Touma Quarter, Old Damascus", rating: 4.5,
        imageUrl: "https://images.pexels.com/photos/2082260/pexels-photo-2082260.jpeg?auto=compress&cs=tinysrgb&w=800", price: 110.0),
    Apartment(id: 4, name: "Dummar Project Studio", description: "Island 15, Qudsiya Suburb", rating: 4.1,
        imageUrl: "https://images.pexels.com/photos/247786/pexels-photo-247786.jpeg?auto=compress&cs=tinysrgb&w=800", price: 95.0),
  ];

  Future<List<Apartment>> fetchApartments() async {
    return mockApartments;
  }
}

class HomeController extends GetxController {
  final apartments = <Apartment>[].obs;
  final allApartments = <Apartment>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchApartmentsData();
  }

  void fetchApartmentsData() async {
    try {
      isLoading.value = true;
      var fetchedApartments = await ApiService().fetchApartments();

      fetchedApartments.sort((a, b) => b.rating.compareTo(a.rating));

      allApartments.assignAll(fetchedApartments);
      apartments.assignAll(fetchedApartments);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load apartments: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void searchApartments(String query) {
    if (query.isEmpty) {
      apartments.assignAll(allApartments);
      return;
    }

    final queryLower = query.toLowerCase();

    final filteredList = allApartments.where((apartment) {
      final nameLower = apartment.name.toLowerCase();
      final descriptionLower = apartment.description.toLowerCase();
      return nameLower.contains(queryLower) || descriptionLower.contains(queryLower);
    }).toList();

    apartments.assignAll(filteredList);
  }
}

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const UserAccountsDrawerHeader(
            accountName: Text("John Doe"),
            accountEmail: Text("john@example.com"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFF0D47A1)),
            ),
            decoration: BoxDecoration(color: Color(0xFF0D47A1)),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () => Get.back(),
          ),
          ListTile(
            leading: const Icon(Icons.book_online),
            title: const Text('My Bookings'),
            onTap: () => Get.back(),
          ),
        ],
      ),
    );
  }
}

class ApartmentCard extends StatelessWidget {
  final Apartment apartment;

  const ApartmentCard({super.key, required this.apartment});

  Widget _buildRatingStars(double rating) {
    List<Widget> stars = [];
    int fullStars = rating.floor();
    bool hasHalfStar = rating - fullStars >= 0.5;

    for (int i = 0; i < 5; i++) {
      if (i < fullStars) {
        stars.add(Icon(Icons.star, color: Colors.yellow.shade700, size: 16.sp));
      } else if (i == fullStars && hasHalfStar) {
        stars.add(Icon(Icons.star_half, color: Colors.yellow.shade700, size: 16.sp));
      } else {
        stars.add(Icon(Icons.star_border, color: Colors.grey, size: 16.sp));
      }
    }

    return Row(
      children: [
        Row(children: stars),
        SizedBox(width: 4.w),
        Text(
          '${apartment.rating.toStringAsFixed(1)}',
          style: TextStyle(fontSize: 14.sp, color: Color(0xFF0D47A1), fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      elevation: 4,
      child: InkWell(
        onTap: () {  },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(8.r)),
              child: Image.network(
                apartment.imageUrl,
                width: double.infinity,
                height: 180.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => SizedBox(
                    width: double.infinity,
                    height: 180.h,
                    child: const Center(child: Icon(Icons.broken_image, color: Colors.grey))),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          apartment.name,
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$${apartment.price.toStringAsFixed(0)}',
                            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
                          ),
                          Text(
                            'Night',
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    children: [
                      _buildRatingStars(apartment.rating),
                      const Spacer(),
                      Icon(Icons.location_on, size: 14.sp, color: Colors.grey),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          apartment.description,
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade700),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeView extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());
  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawer(),
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Container(
                            height: 40.h,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(color: Colors.grey.shade300)
                            ),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Search',
                                hintStyle: TextStyle(fontSize: 16.sp, color: Colors.grey),
                                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                              ),
                              onChanged: (value) => homeController.searchApartments(value),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Builder(
                          builder: (context) => Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(color: Colors.grey.shade300)
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.menu, color: Color(0xFF0D47A1)),
                              onPressed: () => Scaffold.of(context).openEndDrawer(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      "Home",
                      style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D47A1)
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Expanded(
                child: Obx(() {
                  if (homeController.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (homeController.apartments.isEmpty) {
                    return const Center(child: Text("No apartments found matching your search."));
                  }
                  return ListView.builder(
                    itemCount: homeController.apartments.length,
                    itemBuilder: (context, index) {
                      final apartment = homeController.apartments[index];
                      return ApartmentCard(apartment: apartment);
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}