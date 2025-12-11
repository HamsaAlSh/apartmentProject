import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'home.dart';
import 'addApartment.dart';
import 'apartments.dart';

void main() {
  runApp(
    ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: '/welcome',
          getPages: [
            GetPage(name: '/welcome', page: () => const WelcomePage()),
            /*GetPage(name: '/home', page: () =>  HomeView()),*/
            GetPage(name: '/home', page: () =>  ApartmentView()),
        /*GetPage(name: '/home', page: () =>  AddApartmentView(),binding: BindingsBuilder(() {
        Get.lazyPut<AddApartmentController>(
        () => AddApartmentController(),);
            }),
            ),*/
          ],
          home: child,
        );
      },
      child: const WelcomePage(),
    ),
  );
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home_work, color: Color(0xFF0D47A1), size: 36.sp),
            SizedBox(height: 20.h),
            Text(
              "Welcome to bitake",
              style: TextStyle(
                color: Color(0xFF0D47A1),
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30.h),
            ElevatedButton(

              onPressed: () => Get.offAllNamed('/home'),
              child: Text(
                "Go Home",
                style: TextStyle(fontSize: 16.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }
}