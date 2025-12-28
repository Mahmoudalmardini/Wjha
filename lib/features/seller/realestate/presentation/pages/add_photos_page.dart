import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wejha/core/theme/app_colors.dart';
import '../bloc/add_photos/add_photos_bloc.dart';
import '../bloc/add_photos/add_photos_event.dart';
import '../bloc/add_photos/add_photos_state.dart';
import 'general_details_page.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_form_data.dart';

class AddPhotosPage extends StatelessWidget {
  const AddPhotosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddPhotosBloc(),
      child: const AddPhotosView(),
    );
  }
}

class AddPhotosView extends StatelessWidget {
  const AddPhotosView({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppColors.primary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'اضافة اعلان',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20.sp),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'أضف صور للعقار',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade900,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'الرجاء الضغط على زر الاضافة لاضافة صور للعقار من هنا .',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 32.h),
              
              // Image Grids
              Expanded(
                child: BlocBuilder<AddPhotosBloc, AddPhotosState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          // Big Main Image Slot (Index 0)
                          _buildImageSlot(context, state, 0, height: 180.h, isMain: true),
                          SizedBox(height: 16.h),
                          // Grid for remaining 9 slots (Indices 1-9)
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12.w,
                              mainAxisSpacing: 12.h,
                              childAspectRatio: 1,
                            ),
                            itemCount: 9,
                            itemBuilder: (context, gridIndex) {
                              return _buildImageSlot(context, state, gridIndex + 1);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Info Banner
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFBE6),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.orange.shade300, size: 20.sp),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        'يمكنك اضافة 10 صور كحد اقصى و 3 صور كحد ادنى',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Next Button
              BlocBuilder<AddPhotosBloc, AddPhotosState>(
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: state.isReadyToProceed
                          ? () {
                              // Pass photos to GeneralDetailsPage
                              final formData = RealEstateFormData(
                                photos: state.selectedPhotos,
                              );
                              
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => GeneralDetailsPage(formData: formData),
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        disabledBackgroundColor: AppColors.buttonDisabled,
                        foregroundColor: state.isReadyToProceed ? Colors.white : Colors.grey.shade400,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'التالي',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageSlot(
    BuildContext context,
    AddPhotosState state,
    int index, {
    double? height,
    bool isMain = false,
  }) {
    final primaryColor = AppColors.primary;
    final XFile? imageFile = (index < state.selectedPhotos.length)
        ? state.selectedPhotos[index]
        : null;

    return GestureDetector(
      onTap: () {
        if (imageFile == null) {
          context.read<AddPhotosBloc>().add(const PickPhotoEvent());
        } else {
          context.read<AddPhotosBloc>().add(RemovePhotoEvent(index));
        }
      },
      child: DottedBorder(
        color: Colors.grey.shade300,
        strokeWidth: 2,
        dashPattern: const [6, 6],
        borderType: BorderType.RRect,
        radius: Radius.circular(16.r),
        child: Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            image: imageFile != null
                ? DecorationImage(
                    image: FileImage(File(imageFile.path)),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: imageFile == null
              ? Center(
                  child: Icon(
                    Icons.image_outlined,
                    color: primaryColor.withValues(alpha: 0.7),
                    size: isMain ? 40.sp : 28.sp,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}

