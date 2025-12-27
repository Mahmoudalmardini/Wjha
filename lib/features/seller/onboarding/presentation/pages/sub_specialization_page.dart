import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wejha/core/theme/app_colors.dart';
import '../../data/models/sub_category_model.dart';
import '../bloc/sub_specialization/sub_specialization_bloc.dart';
import '../bloc/sub_specialization/sub_specialization_event.dart';
import '../bloc/sub_specialization/sub_specialization_state.dart';
import '../../../realestate/presentation/pages/add_photos_page.dart';

class SubSpecializationPage extends StatelessWidget {
  const SubSpecializationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SubSpecializationBloc()..add(const LoadSubCategories()),
      child: const SubSpecializationView(),
    );
  }
}

class SubSpecializationView extends StatelessWidget {
  const SubSpecializationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SubSpecializationBloc, SubSpecializationState>(
      listener: (context, state) {
        if (state is SubSpecializationFinished) {
          // Navigate to the next screen or show success message
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم الانتهاء من التسجيل'),
              duration: Duration(seconds: 2),
            ),
          );
          // Navigate back to home or profile
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTopBar(context),
                    SizedBox(height: 30.h),
                    _buildTitles(),
                  ],
                ),
              ),
              Expanded(
                child: _buildGridBuilder(),
              ),
              _buildFinishButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return BlocBuilder<SubSpecializationBloc, SubSpecializationState>(
      builder: (context, state) {
        String parentCategory = '';
        if (state is SubSpecializationLoaded) {
          parentCategory = state.parentCategoryName;
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
              padding: EdgeInsets.zero,
              alignment: Alignment.centerRight,
            ),
            Row(
              children: [
                // Progress Bar
                Container(
                  width: 60.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: 30.w,
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                // Category Tag
                if (parentCategory.isNotEmpty)
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.error),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      parentCategory,
                      style: TextStyle(
                        color: AppColors.error,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildTitles() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر نوع تخصصك',
          style: TextStyle(
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          'اختر تخصصك في تطبيقنا واكمل عملية التسجيل لتصبح جزء في عائلة وجهة .',
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color(0xFF757575),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildGridBuilder() {
    return BlocBuilder<SubSpecializationBloc, SubSpecializationState>(
      builder: (context, state) {
        if (state is SubSpecializationLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is SubSpecializationLoaded) {
          return GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // 3 items per row
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 0.85, // Adjust for card height/width ratio
            ),
            itemCount: state.subCategories.length,
            itemBuilder: (context, index) {
              final item = state.subCategories[index];
              final isSelected = item.id == state.selectedSubCategoryId;
              return _buildGridCard(context, item, isSelected);
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildGridCard(
      BuildContext context, SubCategoryModel item, bool isSelected) {
    final primaryColor = AppColors.error;
    return InkWell(
      onTap: () {
        context.read<SubSpecializationBloc>().add(SelectSubCategory(item.id));
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(item.icon, color: primaryColor, size: 24.sp),
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                item.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? primaryColor : Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinishButton(BuildContext context) {
    return BlocBuilder<SubSpecializationBloc, SubSpecializationState>(
      builder: (context, state) {
        bool isEnabled = false;
        String? selectedId;
        if (state is SubSpecializationLoaded) {
          isEnabled = state.selectedSubCategoryId != null;
          selectedId = state.selectedSubCategoryId;
        }

        return Padding(
          padding: EdgeInsets.all(24.w),
          child: SizedBox(
            width: double.infinity,
            height: 56.h,
            child: ElevatedButton(
              onPressed: isEnabled
                  ? () {
                      // Check if selected category is '2' (عقار للبيع)
                      if (selectedId == '2') {
                        // Navigate to add photos page
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AddPhotosPage(),
                          ),
                        );
                      } else {
                        // For other categories, proceed with normal finish flow
                        context
                            .read<SubSpecializationBloc>()
                            .add(const FinishSelection());
                      }
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                disabledBackgroundColor: Colors.grey[300],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: Text(
                'انهاء',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}





