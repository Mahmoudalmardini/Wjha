import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CommunityBanner extends StatelessWidget {
  final String title;
  final Color color;
  final String imageUrl;
  final double height;
  final bool hasButton;
  final String? buttonText;
  final bool isWide;
  final VoidCallback onTap;

  const CommunityBanner({
    super.key,
    required this.title,
    required this.color,
    required this.imageUrl,
    this.height = 200,
    this.hasButton = false,
    this.buttonText,
    this.isWide = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: color,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                color: color.withOpacity(0.6),
                colorBlendMode: BlendMode.multiply,
                placeholder: (context, url) => Container(
                  color: color,
                ),
                errorWidget: (context, url, error) => Container(
                  color: color,
                ),
              ),
            ),
            // Content
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Top tag
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      'جديد',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  // Bottom content
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 3,
                      ),
                      if (hasButton && buttonText != null) ...[
                        SizedBox(height: 16.h),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 24.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            buttonText!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  
                  // Arrow for wide banners
                  if (isWide)
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Icon(Icons.arrow_back_ios, color: Colors.white, size: 20.sp),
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

