import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wejha/core/theme/app_colors.dart';

class CommunityHeader extends StatelessWidget {
  final int selectedTab;
  final Function(int) onTabChanged;
  final VoidCallback onSearchTap;

  const CommunityHeader({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
    required this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(top: 16.h, left: 16.w, right: 16.w),
      child: Column(
        children: [
          Row(
            children: [
              InkWell(
                onTap: onSearchTap,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(8.w),
                  child: Icon(Icons.search, color: Colors.grey, size: 24.sp),
                ),
              ),
              const Spacer(),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => onTabChanged(0),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: selectedTab == 0 ? AppColors.primary : Colors.transparent,
                          width: 2.h,
                        ),
                      ),
                    ),
                    child: Text(
                      'قسم المجتمع',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: selectedTab == 0 ? AppColors.primary : Colors.grey,
                        fontWeight: selectedTab == 0 ? FontWeight.bold : FontWeight.normal,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => onTabChanged(1),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: selectedTab == 1 ? AppColors.primary : Colors.transparent,
                          width: 2.h,
                        ),
                      ),
                    ),
                    child: Text(
                      'قسم التسوق',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: selectedTab == 1 ? AppColors.primary : Colors.grey,
                        fontWeight: selectedTab == 1 ? FontWeight.bold : FontWeight.normal,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

