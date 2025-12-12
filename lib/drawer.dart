import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'addApartment.dart';
import 'apartments.dart';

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
            leading: const Icon(Icons.maps_home_work_rounded),
            title: const Text('Apartments'),
            onTap: () {
              Get.back();
              Get.to(() => ApartmentView());
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_home),
            title: const Text('Add apartment'),
            onTap: () {
              Get.back();
              Get.to(
                    () => const AddApartmentView(),
                binding: BindingsBuilder(() {
                  Get.lazyPut(() => AddApartmentController());
                }),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () => Get.back(),
          ),
          ListTile(
            leading: const Icon(Icons.book_online),
            title: const Text('My Bookings'),
            onTap: () => Get.back(),
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text('My wallet'),
            onTap: () => Get.back(),
          ),
          ListTile(
            leading: const Icon(Icons.favorite, color: Colors.red),
            title: const Text('Favorite'),
            onTap: () => Get.back(),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('About us'),
            onTap: () => Get.back(),
          ),
          ListTile(
            leading: const Icon(Icons.login_outlined),
            title: const Text('Logout'),
            onTap: () => Get.back(),
          ),
        ],
      ),
    );
  }
}