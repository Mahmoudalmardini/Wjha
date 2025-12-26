import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../injection_container.dart' as di;
import '../bloc/community_bloc.dart';
import '../bloc/community_event.dart';
import '../bloc/community_state.dart';

/// Example page demonstrating how to use the Community Listings feature
/// This page shows how to fetch and display different types of listings
class CommunityListingsPage extends StatelessWidget {
  const CommunityListingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<CommunityBloc>()
        ..add(const LoadFeaturedListings(limit: 10)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Community Listings'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                context.read<CommunityBloc>().add(const RefreshListings());
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // Tabs for different listing types
            _buildListingTypeTabs(context),
            
            // Listings display
            Expanded(
              child: BlocBuilder<CommunityBloc, CommunityState>(
                builder: (context, state) {
                  if (state is CommunityLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  if (state is CommunityError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Error: ${state.message}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          ),
                          SizedBox(height: 16.h),
                          ElevatedButton(
                            onPressed: () {
                              context.read<CommunityBloc>().add(
                                const LoadFeaturedListings(limit: 10),
                              );
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }
                  
                  if (state is CommunityListingsLoaded) {
                    if (state.response.listings.isEmpty) {
                      return const Center(
                        child: Text('No listings found'),
                      );
                    }
                    
                    return ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: state.response.listings.length,
                      itemBuilder: (context, index) {
                        final listing = state.response.listings[index];
                        return Card(
                          margin: EdgeInsets.only(bottom: 12.h),
                          child: ListTile(
                            leading: listing.images.isNotEmpty
                                ? Image.network(
                                    listing.images.first,
                                    width: 60.w,
                                    height: 60.h,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.image_not_supported,
                                        size: 60.w,
                                      );
                                    },
                                  )
                                : Icon(Icons.image, size: 60.w),
                            title: Text(listing.title),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (listing.description != null)
                                  Text(
                                    listing.description!,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                if (listing.price != null)
                                  Text(
                                    '${listing.price} ${listing.currency ?? ''}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                if (listing.city != null)
                                  Text('Location: ${listing.city}'),
                              ],
                            ),
                            isThreeLine: true,
                            onTap: () {
                              // Handle listing tap - navigate to details page
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Tapped on ${listing.title}'),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  }
                  
                  if (state is CommunityPopularSearchesLoaded) {
                    return ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: state.searches.length,
                      itemBuilder: (context, index) {
                        final search = state.searches[index];
                        return ListTile(
                          leading: const Icon(Icons.search),
                          title: Text(search.query),
                          trailing: Chip(
                            label: Text('${search.count}'),
                          ),
                        );
                      },
                    );
                  }
                  
                  if (state is CommunityRecentSearchesLoaded) {
                    return ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: state.searches.length,
                      itemBuilder: (context, index) {
                        final search = state.searches[index];
                        return ListTile(
                          leading: const Icon(Icons.history),
                          title: Text(search.query),
                          subtitle: Text(
                            search.timestamp.toString(),
                          ),
                        );
                      },
                    );
                  }
                  
                  return const Center(
                    child: Text('Select a listing type to view'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListingTypeTabs(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        children: [
          _buildTab(
            context,
            'Featured',
            () => context.read<CommunityBloc>().add(
              const LoadFeaturedListings(limit: 10),
            ),
          ),
          SizedBox(width: 8.w),
          _buildTab(
            context,
            'Recent',
            () => context.read<CommunityBloc>().add(
              const LoadRecentListings(limit: 10),
            ),
          ),
          SizedBox(width: 8.w),
          _buildTab(
            context,
            'Popular',
            () => context.read<CommunityBloc>().add(
              const LoadPopularListings(limit: 10),
            ),
          ),
          SizedBox(width: 8.w),
          _buildTab(
            context,
            'Nearby',
            () => context.read<CommunityBloc>().add(
              const LoadNearbyListings(
                lat: 31.5, // Example coordinates
                lng: 34.5,
                radius: 10,
                limit: 10,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          _buildTab(
            context,
            'Popular Searches',
            () => context.read<CommunityBloc>().add(
              const LoadPopularSearches(),
            ),
          ),
          SizedBox(width: 8.w),
          _buildTab(
            context,
            'Recent Searches',
            () => context.read<CommunityBloc>().add(
              const LoadRecentSearches(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(BuildContext context, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: Theme.of(context).primaryColor,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

