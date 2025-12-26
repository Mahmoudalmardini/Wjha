import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wejha/core/theme/app_colors.dart';
import '../../../listings/domain/entities/community_listing.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CommunityListingCard extends StatelessWidget {
  final CommunityListing listing;
  final VoidCallback onTap;

  const CommunityListingCard({
    super.key,
    required this.listing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Get the first image or use placeholder
    final imageUrl = listing.images.isNotEmpty ? listing.images.first : null;
    
    // Format price with currency
    final priceText = listing.price != null
        ? '${listing.price!.toStringAsFixed(0)} ${listing.currency ?? 'ل.س'}'
        : 'السعر غير محدد';

    return InkWell(
      onTap: onTap,
      child: Container(
        width: 150.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            imageUrl != null
                ? CachedNetworkImage(
                    imageUrl: imageUrl,
                    height: 100.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: 100.h,
                      color: Colors.grey[300],
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 100.h,
                      color: Colors.grey[300],
                      child: Icon(Icons.image, size: 40.sp, color: Colors.grey),
                    ),
                  )
                : Container(
                    height: 100.h,
                    color: Colors.grey[300],
                    child: Icon(Icons.image, size: 40.sp, color: Colors.grey),
                  ),
            // Content
            Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    priceText,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                  // Show city if available
                  if (listing.city != null) ...[
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 10.sp, color: Colors.grey),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            listing.city!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

