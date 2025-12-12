import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'drawer.dart';

const Color primaryDarkBlue = Color(0xFF0D47A1);
const Color lightBackgroundColor = Color(0xFFF5F5F5);


class AddApartmentController extends GetxController {

  final formKey = GlobalKey<FormState>();
  final selectedImages = <XFile>[].obs;

  final name = ''.obs;
  final address = ''.obs;
  final description = ''.obs;
  final price = 0.0.obs;
  final isSaving = false.obs;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  Future<void> pickImages() async {
    final ImagePicker picker = ImagePicker();
    int maxSelection = 3 - selectedImages.length;

    if (maxSelection <= 0) {
      Get.snackbar('Limit Reached', 'You have already selected 3 images.', backgroundColor: Colors.yellow.shade700, colorText: Colors.black);
      return;
    }
    final List<XFile> images = await picker.pickMultiImage(imageQuality: 70, limit: maxSelection);

    if (images.isNotEmpty) {
      selectedImages.addAll(images.take(maxSelection));
      Get.snackbar('Selected', 'Added ${images.length} new image(s).', duration: const Duration(seconds: 2), backgroundColor: primaryDarkBlue, colorText: Colors.white);
    }
  }

  void removeImage(XFile image) {
    selectedImages.remove(image);
    Get.snackbar('Deleted', 'Image removed successfully.', duration: const Duration(milliseconds: 800), backgroundColor: Colors.red.shade400, colorText: Colors.white);
  }

  void saveApartment() async {
    name.value = nameController.text;
    address.value = addressController.text;
    description.value = descriptionController.text;
    updatePrice(priceController.text);

    if (formKey.currentState!.validate() && selectedImages.isNotEmpty) {
      isSaving.value = true;
      Get.snackbar('Saving...', 'Apartment is being added...', duration: const Duration(seconds: 1));

      await Future.delayed(const Duration(seconds: 3));

      isSaving.value = false;
      Get.snackbar('Success','Apartment added successfully!',backgroundColor: Colors.green.shade400,colorText: Colors.white,duration: const Duration(seconds: 3),);
    } else {
      String errorMsg = selectedImages.isEmpty ? 'Please select at least one image.' : 'Please fill all required fields.';
      Get.snackbar('Input Error', errorMsg, backgroundColor: Colors.red.shade400, colorText: Colors.white, duration: const Duration(seconds: 3));
    }
  }

  void updatePrice(String? value) {
    if (value != null && value.isNotEmpty) {
      try {
        price.value = double.parse(value);
      } catch (e) {
        price.value = 0.0;
      }
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    super.onClose();
  }
}


class AddApartmentView extends GetView<AddApartmentController> {
  const AddApartmentView({super.key});

  Widget _buildPillTextField({
    required String labelText,
    required TextEditingController controller,
    String? Function(String?)? validator,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: primaryDarkBlue,
          ),
        ),
        SizedBox(height: 5.h),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style: TextStyle(color: primaryDarkBlue),
          decoration: InputDecoration(
            hintText: 'Enter $labelText',
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Icon(icon, color: primaryDarkBlue.withOpacity(0.7)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.r),
              borderSide: BorderSide(
                color: Colors.white,
                width: 1.w,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.r),
              borderSide: BorderSide(
                color: Colors.red.shade600,
                width: 2.w,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.r),
              borderSide: BorderSide(
                color: Colors.red.shade400,
                width: 1.w,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.r),
              borderSide: BorderSide(
                color: Colors.red.shade600,
                width: 2.w,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
          ),
        ),
        SizedBox(height: 15.h),
      ],
    );
  }

  Widget _buildImagePreview(XFile imageFile) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.file(
            File(imageFile.path),
            fit: BoxFit.cover,
            width: double.infinity,
            height: 100.h,
          ),
        ),
        Positioned(
          top: 5.h,
          right: 5.w,
          child: GestureDetector(
            onTap: () => controller.removeImage(imageFile),
            child: CircleAvatar(
              radius: 12.r,
              backgroundColor: Colors.red.withOpacity(0.8),
              child: Icon(Icons.close, size: 14.sp, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImagePlaceholder() {
    return GestureDetector(
      onTap: controller.pickImages,
      child: Obx(() {
        bool needsAttention = controller.selectedImages.isEmpty;
        return Container(
          height: 100.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: needsAttention ? Colors.indigo : primaryDarkBlue,
              width: needsAttention ? 2.w : 1.w,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_a_photo, size: 30.sp, color: primaryDarkBlue.withOpacity(0.6)),
                SizedBox(height: 5.h),
                Text('Add Image', style: TextStyle(color: primaryDarkBlue, fontSize: 14.sp)),
              ],
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      endDrawer: const CustomDrawer(),
      backgroundColor: lightBackgroundColor,
      appBar: AppBar(
        title: const Text('Add New Apartment',style: TextStyle(fontWeight: FontWeight.bold,),),
        backgroundColor: Colors.white,
        foregroundColor: primaryDarkBlue,
      ),
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: ListView(
              children: <Widget>[
                _buildPillTextField(
                  labelText: 'Apartment Name',
                  icon: Icons.add_home,
                  controller: controller.nameController,
                  validator: (value) => (value == null || value.isEmpty) ? 'Please enter the apartment name' : null,
                ),

                _buildPillTextField(
                  labelText: 'Address / Location',
                  icon: Icons.location_on_outlined,
                  controller: controller.addressController,
                  validator: (value) => (value == null || value.isEmpty) ? 'Please enter the address/location' : null,
                  maxLines: 2,
                ),

                _buildPillTextField(
                  labelText: 'Description Details',
                  icon: Icons.description_rounded,
                  controller: controller.descriptionController,
                  validator: (value) => (value == null || value.isEmpty) ? 'Please enter description details' : null,
                  maxLines: 3,
                ),

                _buildPillTextField(
                  labelText: 'Price (\$)',
                  icon: Icons.attach_money,
                  controller: controller.priceController,
                  keyboardType: TextInputType.number,
                  validator: (value) => (value == null || double.tryParse(value) == null) ? 'Please enter a valid price' : null,
                ),

                SizedBox(height: 20.h),

                Card(
                  elevation: 3,
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
                  child: Padding(
                    padding: EdgeInsets.all(15.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Apartment Images (1 - 3 images):',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: primaryDarkBlue,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Obx(() {
                          final images = controller.selectedImages;
                          int placeholdersCount = 3 - images.length;
                          List<Widget> gridItems = [];

                          gridItems.addAll(images.map((img) => _buildImagePreview(img)));
                          for (int i = 0; i < placeholdersCount; i++) {
                            gridItems.add(_buildImagePlaceholder());
                          }

                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 3,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 10.w,
                              mainAxisSpacing: 10.h,
                              childAspectRatio: 1.0,
                            ),
                            itemBuilder: (context, index) {
                              return gridItems[index];
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 30.h),

                Obx(() => ElevatedButton(
                  onPressed: controller.isSaving.isTrue ? null : controller.saveApartment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 55.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                    elevation: 5,
                  ),
                  child: controller.isSaving.isTrue
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                    'Add Apartment',
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}