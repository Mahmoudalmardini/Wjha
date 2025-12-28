import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wejha/core/theme/app_colors.dart';
import '../bloc/specialization/specialization_bloc.dart';
import '../bloc/specialization/specialization_event.dart';
import '../bloc/specialization/specialization_state.dart';
import '../widgets/selection_card.dart';
import 'sub_specialization_page.dart';

class SpecializationPage extends StatelessWidget {
  const SpecializationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SpecializationBloc(),
      child: const SpecializationView(),
    );
  }
}

class SpecializationView extends StatelessWidget {
  const SpecializationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SpecializationBloc, SpecializationState>(
      listener: (context, state) {
        if (state is SpecializationSelected) {
          if (state.selectedType == SpecializationType.community) {
            // Navigate to sub-specialization page
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const SubSpecializationPage(),
              ),
            );
          } else if (state.selectedType == SpecializationType.sales) {
            // Show placeholder or navigate to sales setup
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('قسم المبيعات - قيد التطوير'),
                duration: Duration(seconds: 2),
              ),
            );
          }
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),
                _buildTopBar(context),
                SizedBox(height: 40.h),
                _buildTitles(),
                SizedBox(height: 40.h),
                _buildSelectionCards(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          padding: EdgeInsets.zero,
          alignment: Alignment.centerRight,
        ),
        // Custom Progress Indicator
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
              width: 30.w, // Half width for progress
              decoration: BoxDecoration(
                color: AppColors.error, // Red color
                borderRadius: BorderRadius.circular(3.r),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitles() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر مجال تخصصك',
          style: TextStyle(
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          'اختر مجال تخصصك في تطبيقنا واكمل عملية التسجيل لتصبح جزء في عائلة وجهة .',
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color(0xFF757575),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSelectionCards(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SelectionCard(
            title: 'اعلان في قسم\nالمجتمع',
            icon: Icons.storefront_outlined,
            iconColor: AppColors.error,
            backgroundColor: const Color(0xFFFFEBEE),
            onTap: () {
              context.read<SpecializationBloc>().add(
                    const SelectSpecialization(SpecializationType.community),
                  );
            },
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: SelectionCard(
            title: 'اعلان في قسم\nالمبيعات',
            icon: Icons.shopping_cart_outlined,
            iconColor: const Color(0xFF1976D2),
            backgroundColor: const Color(0xFFE3F2FD),
            onTap: () {
              context.read<SpecializationBloc>().add(
                    const SelectSpecialization(SpecializationType.sales),
                  );
            },
          ),
        ),
      ],
    );
  }
}








