import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wejha/core/theme/app_colors.dart';
import 'package:wejha/injection_container.dart' as di;
import '../../../listings/presentation/bloc/community_bloc.dart';
import '../../../listings/presentation/bloc/community_event.dart';
import '../../../listings/presentation/bloc/community_state.dart';
import '../widgets/community_header.dart';
import '../widgets/community_section_title.dart';
import '../widgets/community_listing_card.dart';
import '../widgets/community_category_item.dart';
import '../widgets/community_banner.dart';
import '../widgets/community_action_button.dart';

class CommunityHomePage extends StatefulWidget {
  final bool showScaffold;
  final bool showBottomNav;
  
  const CommunityHomePage({
    super.key,
    this.showScaffold = true,
    this.showBottomNav = true,
  });

  @override
  State<CommunityHomePage> createState() => _CommunityHomePageState();
}

class _CommunityHomePageState extends State<CommunityHomePage> {
  int _selectedIndex = 0;
  int _selectedTab = 0; // 0: Community, 1: Shopping

  @override
  void initState() {
    super.initState();
    // Load initial data
    _loadCommunityData();
  }

  void _loadCommunityData() {
    context.read<CommunityBloc>().add(const LoadFeaturedListings(limit: 5));
    context.read<CommunityBloc>().add(const LoadRecentListings(limit: 5));
    context.read<CommunityBloc>().add(const LoadPopularListings(limit: 5));
  }

  @override
  Widget build(BuildContext context) {
    final content = RefreshIndicator(
      onRefresh: () async {
        _loadCommunityData();
      },
      child: CustomScrollView(
        slivers: [
          // 1. Header Section (Search and Tabs) - Only show when standalone
          if (widget.showScaffold)
            SliverToBoxAdapter(
              child: CommunityHeader(
                selectedTab: _selectedTab,
                onTabChanged: (index) {
                  setState(() {
                    _selectedTab = index;
                  });
                },
                onSearchTap: () {
                  Navigator.pushNamed(context, '/search');
                },
              ),
            ),

          // 2. Best Offers Section
          SliverToBoxAdapter(
            child: CommunitySectionTitle(
              title: 'افضل عروض 2025',
              icon: Icons.flash_on,
              iconColor: Colors.amber,
              onTap: () {
                // Navigate to featured listings page
              },
            ),
          ),
          SliverToBoxAdapter(
            child: _buildFeaturedListings(),
          ),

          // 3. Latest Ads Section
          SliverToBoxAdapter(
            child: CommunitySectionTitle(
              title: 'احدث الاعلانات',
              icon: Icons.campaign,
              iconColor: AppColors.primary,
              onTap: () {
                // Navigate to recent listings page
              },
            ),
          ),
          SliverToBoxAdapter(
            child: _buildRecentListings(),
          ),

          // 4. Top Categories Section
          SliverToBoxAdapter(
            child: CommunitySectionTitle(
              title: 'ابرز الفئات',
              icon: Icons.star_border,
              iconColor: AppColors.primary,
              onTap: () {
                // Navigate to categories page
              },
            ),
          ),
          SliverToBoxAdapter(child: _buildCategories()),

          // 5. Small Pink Banner
          SliverToBoxAdapter(child: _buildSmallBanner()),

          // 6. Twin Banners (Electronics / Winter Sale)
          SliverToBoxAdapter(child: _buildTwinBanners()),

          // 7. Wide Banner (60% Discount)
          SliverToBoxAdapter(child: _buildWideBanner()),

          // 8. Highest Rated Section
          SliverToBoxAdapter(
            child: CommunitySectionTitle(
              title: 'الاعلى تقييماً',
              icon: Icons.star,
              iconColor: Colors.orange,
              onTap: () {
                // Navigate to popular listings page
              },
            ),
          ),
          SliverToBoxAdapter(
            child: _buildPopularListings(),
          ),

          // 9. Bottom Action Buttons
          SliverToBoxAdapter(child: _buildBottomActionButtons()),

          // Add some bottom padding for scrolling past the FAB
          SliverToBoxAdapter(child: SizedBox(height: widget.showScaffold ? 80.h : 24.h)),
        ],
      ),
    );

    if (widget.showScaffold) {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        body: SafeArea(child: content),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Navigate to add listing page
          },
          backgroundColor: AppColors.primary,
          shape: const CircleBorder(),
          child: Icon(Icons.add, color: Colors.white, size: 30.sp),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: widget.showBottomNav ? _buildBottomNavBar() : null,
      );
    } else {
      return Container(
        color: Colors.grey[50],
        child: content,
      );
    }
  }

  // --- Featured Listings Widget ---
  Widget _buildFeaturedListings() {
    return BlocBuilder<CommunityBloc, CommunityState>(
      builder: (context, state) {
        if (state is CommunityLoading) {
          return SizedBox(
            height: 200.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is CommunityListingsLoaded && state.listingType == 'featured') {
          final listings = state.response.listings;
          
          if (listings.isEmpty) {
            return SizedBox(
              height: 200.h,
              child: Center(
                child: Text(
                  'لا توجد عروض متاحة',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                ),
              ),
            );
          }

          return SizedBox(
            height: 200.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              scrollDirection: Axis.horizontal,
              itemCount: listings.length,
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                return CommunityListingCard(
                  listing: listings[index],
                  onTap: () {
                    // Navigate to listing details
                  },
                );
              },
            ),
          );
        }

        if (state is CommunityError) {
          return SizedBox(
            height: 200.h,
            child: Center(
              child: Text(
                state.message,
                style: TextStyle(fontSize: 14.sp, color: Colors.red),
              ),
            ),
          );
        }

        return SizedBox(height: 200.h);
      },
    );
  }

  // --- Recent Listings Widget ---
  Widget _buildRecentListings() {
    return BlocBuilder<CommunityBloc, CommunityState>(
      builder: (context, state) {
        if (state is CommunityLoading) {
          return SizedBox(
            height: 190.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is CommunityListingsLoaded && state.listingType == 'recent') {
          final listings = state.response.listings;
          
          if (listings.isEmpty) {
            return SizedBox(
              height: 190.h,
              child: Center(
                child: Text(
                  'لا توجد إعلانات حديثة',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                ),
              ),
            );
          }

          return SizedBox(
            height: 190.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              scrollDirection: Axis.horizontal,
              itemCount: listings.length,
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                return CommunityListingCard(
                  listing: listings[index],
                  onTap: () {
                    // Navigate to listing details
                  },
                );
              },
            ),
          );
        }

        return SizedBox(height: 190.h);
      },
    );
  }

  // --- Popular Listings Widget ---
  Widget _buildPopularListings() {
    return BlocBuilder<CommunityBloc, CommunityState>(
      builder: (context, state) {
        if (state is CommunityLoading) {
          return SizedBox(
            height: 190.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is CommunityListingsLoaded && state.listingType == 'popular') {
          final listings = state.response.listings;
          
          if (listings.isEmpty) {
            return SizedBox(
              height: 190.h,
              child: Center(
                child: Text(
                  'لا توجد إعلانات شائعة',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                ),
              ),
            );
          }

          return SizedBox(
            height: 190.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              scrollDirection: Axis.horizontal,
              itemCount: listings.length,
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                return CommunityListingCard(
                  listing: listings[index],
                  onTap: () {
                    // Navigate to listing details
                  },
                );
              },
            ),
          );
        }

        return SizedBox(height: 190.h);
      },
    );
  }

  // --- Categories Widget ---
  Widget _buildCategories() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CommunityCategoryItem(
            title: 'عقار للايجار',
            icon: Icons.home_work_outlined,
            onTap: () {
              // Navigate to rental listings
            },
          ),
          CommunityCategoryItem(
            title: 'عقار للبيع',
            icon: Icons.monetization_on_outlined,
            onTap: () {
              // Navigate to sale listings
            },
          ),
          CommunityCategoryItem(
            title: 'الخدمات',
            icon: Icons.settings_outlined,
            onTap: () {
              // Navigate to services
            },
          ),
        ],
      ),
    );
  }

  // --- Small Banner Widget ---
  Widget _buildSmallBanner() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: InkWell(
        onTap: () {
          // Navigate to custom order page
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.star_border, color: Colors.red.shade300, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  'اطلب عقارك الخاص الان',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            Icon(Icons.arrow_back_ios_new, size: 16.sp, color: Colors.red.shade300),
          ],
        ),
      ),
    );
  }

  // --- Twin Banners Widget ---
  Widget _buildTwinBanners() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: CommunityBanner(
              title: 'عروض على الهواتف والالكترونيات',
              color: Colors.blue.shade800,
              imageUrl: 'https://picsum.photos/seed/electronics/300/400',
              height: 250.h,
              onTap: () {
                // Navigate to electronics
              },
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: CommunityBanner(
              title: 'تخفيضات نهاية موسم الشتاء',
              color: Colors.pink.shade300,
              imageUrl: 'https://picsum.photos/seed/winter/300/400',
              height: 250.h,
              hasButton: true,
              buttonText: 'استكشف',
              onTap: () {
                // Navigate to winter sale
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- Wide Banner Widget ---
  Widget _buildWideBanner() {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: CommunityBanner(
        title: 'حسومات تصل الى %60 على السعر الاصلي للملابس',
        color: Colors.brown.shade700,
        imageUrl: 'https://picsum.photos/seed/fashion/600/250',
        height: 180.h,
        isWide: true,
        onTap: () {
          // Navigate to fashion sale
        },
      ),
    );
  }

  // --- Bottom Action Buttons Widget ---
  Widget _buildBottomActionButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: Row(
        children: [
          Expanded(
            child: CommunityActionButton(
              title: 'طلب توظيف',
              icon: Icons.cases_outlined,
              color: AppColors.primary,
              onTap: () {
                // Navigate to job application
              },
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: CommunityActionButton(
              title: 'فرصة عمل',
              icon: Icons.work_outline,
              color: Colors.grey.shade800,
              onTap: () {
                // Navigate to job opportunities
              },
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: CommunityActionButton(
              title: 'مناقصات',
              icon: Icons.gavel,
              color: const Color(0xFF4CD99E),
              onTap: () {
                // Navigate to tenders
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- Bottom Navigation Bar ---
  Widget _buildBottomNavBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: SizedBox(
        height: 60.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.home_filled, 'الرئيسية'),
            _buildNavItem(1, Icons.favorite_border, 'المفضلة'),
            SizedBox(width: 48.w), // Space for FAB
            _buildNavItem(2, Icons.notifications_none, 'الاشعارات'),
            _buildNavItem(3, Icons.person_outline, 'حسابي'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
        
        // Navigate based on index
        switch (index) {
          case 0:
            // Already on home
            break;
          case 1:
            // Navigate to favorites
            break;
          case 2:
            // Navigate to notifications
            break;
          case 3:
            Navigator.pushNamed(context, '/profile');
            break;
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
                    color: isSelected ? AppColors.primary : Colors.grey,
            size: 24.sp,
          ),
          Text(
            label,
            style: TextStyle(
                    color: isSelected ? AppColors.primary : Colors.grey,
              fontSize: 11.sp,
            ),
          ),
        ],
      ),
    );
  }
}

