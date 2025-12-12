import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'apartmentInfo.dart';
import 'drawer.dart';


class ApartmentController extends GetxController {
  final apartments = <Apartment>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchApartmentsData();
  }

  void fetchApartmentsData() async {
    try {
      isLoading.value = true;
      apartments.assignAll(await ApiService().fetchApartments());
    } catch (e) {
      Get.snackbar('Error', 'Failed to load apartments: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white
      );
    } finally {
      isLoading.value = false;
    }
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
        stars.add(Icon(Icons.star, color: Colors.yellow.shade700, size: 14.sp));
      } else if (i == fullStars && hasHalfStar) {
        stars.add(Icon(Icons.star_half, color: Colors.yellow.shade700, size: 14.sp));
      } else {
        stars.add(Icon(Icons.star_border, color: Colors.grey, size: 14.sp));
      }
    }

    return Row(
      children: [
        Row(children: stars),
        SizedBox(width: 4.w),
        Text(
          '${apartment.rating.toStringAsFixed(1)}',
          style: TextStyle(fontSize: 12.sp, color: Color(0xFF0D37A1), fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: InkWell(
        onTap: () {  },
        borderRadius: BorderRadius.circular(10.r),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.network(
                  apartment.imageUrl,
                  width: 100.w,
                  height: 100.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(child: Icon(Icons.broken_image, color: Colors.grey, size: 30.sp)),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      apartment.name,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D37A1)
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      apartment.description,
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: Color(0xFF0D37A1)
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8.h),
                    _buildRatingStars(apartment.rating),
                    SizedBox(height: 8.h),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '\$${apartment.price.toStringAsFixed(0)}',
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Color(0xFF0D37A1)),
                            ),
                            TextSpan(
                              text: ' / Night',
                              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ApartmentView extends StatelessWidget {
  final ApartmentController apartmentController = Get.put(ApartmentController());
  ApartmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawer(),
      appBar: AppBar(
        title: Text(
          "Apartments",
          style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D37A1)
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Obx(() {
          if (apartmentController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          if (apartmentController.apartments.isEmpty) {
            return const Center(child: Text("No apartments found.", style: TextStyle(color: Color(0xFF0D37A1))));
          }
          return ListView.builder(
            itemCount: apartmentController.apartments.length,
            itemBuilder: (context, index) {
              final apartment = apartmentController.apartments[index];
              return ApartmentCard(apartment: apartment);
            },
          );
        }),
      ),
    );
  }
}