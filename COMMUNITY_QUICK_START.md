# Community Listings - Quick Start Guide

## 🚀 Quick Integration

### Step 1: Navigate to the Example Page

```dart
import 'package:wejha/features/community/listings/presentation/pages/community_listings_page.dart';

// In your navigation code:
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => CommunityListingsPage()),
);
```

### Step 2: Or Use in Your Own Widget

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_bloc.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_event.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_state.dart';
import 'package:wejha/injection_container.dart' as di;

class MyCustomListingsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<CommunityBloc>()
        ..add(const LoadFeaturedListings(limit: 10)),
      child: BlocBuilder<CommunityBloc, CommunityState>(
        builder: (context, state) {
          if (state is CommunityLoading) {
            return Center(child: CircularProgressIndicator());
          }
          
          if (state is CommunityError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          
          if (state is CommunityListingsLoaded) {
            return ListView.builder(
              itemCount: state.response.listings.length,
              itemBuilder: (context, index) {
                final listing = state.response.listings[index];
                return Card(
                  child: ListTile(
                    title: Text(listing.title),
                    subtitle: Text(listing.description ?? ''),
                    trailing: Text('${listing.price ?? ''} ${listing.currency ?? ''}'),
                  ),
                );
              },
            );
          }
          
          return Container();
        },
      ),
    );
  }
}
```

## 📱 Common Use Cases

### 1. Featured Listings Section (Home Page)

```dart
BlocProvider(
  create: (context) => di.sl<CommunityBloc>()
    ..add(const LoadFeaturedListings(limit: 5)),
  child: BlocBuilder<CommunityBloc, CommunityState>(
    builder: (context, state) {
      if (state is CommunityListingsLoaded) {
        return SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: state.response.listings.length,
            itemBuilder: (context, index) {
              final listing = state.response.listings[index];
              return FeaturedListingCard(listing: listing);
            },
          ),
        );
      }
      return SizedBox.shrink();
    },
  ),
);
```

### 2. Recent Listings Feed

```dart
context.read<CommunityBloc>().add(
  const LoadRecentListings(limit: 20, page: 1),
);
```

### 3. Nearby Listings (with user location)

```dart
// Get user's location first
final position = await Geolocator.getCurrentPosition();

// Load nearby listings
context.read<CommunityBloc>().add(
  LoadNearbyListings(
    lat: position.latitude,
    lng: position.longitude,
    radius: 5.0, // 5 km radius
    limit: 20,
  ),
);
```

### 4. Similar Listings (Product Detail Page)

```dart
// On a listing detail page, show similar items
BlocProvider(
  create: (context) => di.sl<CommunityBloc>()
    ..add(LoadSimilarListings(listingId: widget.listingId, limit: 5)),
  child: SimilarListingsSection(),
);
```

### 5. Pagination (Infinite Scroll)

```dart
class MyListingsPage extends StatefulWidget {
  @override
  _MyListingsPageState createState() => _MyListingsPageState();
}

class _MyListingsPageState extends State<MyListingsPage> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<CommunityBloc>().add(
      LoadFeaturedListings(limit: 10, page: _currentPage),
    );
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent * 0.9) {
      // Load more when near bottom
      _currentPage++;
      context.read<CommunityBloc>().add(
        LoadFeaturedListings(limit: 10, page: _currentPage),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(controller: _scrollController);
  }
}
```

## 🎨 UI Examples

### Horizontal Featured List

```dart
Widget buildFeaturedSection(CommunityListingsResponse response) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsets.all(16),
        child: Text('Featured Listings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
      SizedBox(
        height: 250,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16),
          itemCount: response.listings.length,
          itemBuilder: (context, index) {
            final listing = response.listings[index];
            return Container(
              width: 200,
              margin: EdgeInsets.only(right: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (listing.images.isNotEmpty)
                      Image.network(listing.images.first, height: 150, width: 200, fit: BoxFit.cover),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(listing.title, maxLines: 2, style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('${listing.price} ${listing.currency ?? ''}', style: TextStyle(color: Colors.green)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
}
```

### Grid View

```dart
Widget buildGridView(CommunityListingsResponse response) {
  return GridView.builder(
    padding: EdgeInsets.all(16),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      childAspectRatio: 0.7,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
    ),
    itemCount: response.listings.length,
    itemBuilder: (context, index) {
      final listing = response.listings[index];
      return Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (listing.images.isNotEmpty)
              Image.network(listing.images.first, height: 150, fit: BoxFit.cover),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(listing.title, maxLines: 2, style: TextStyle(fontWeight: FontWeight.bold)),
                    Spacer(),
                    Text('${listing.price} ${listing.currency ?? ''}', style: TextStyle(color: Colors.green)),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
```

## 🔄 State Management Cheat Sheet

| Event | State | Use Case |
|-------|-------|----------|
| `LoadFeaturedListings` | `CommunityListingsLoaded` | Show featured items |
| `LoadRecentListings` | `CommunityListingsLoaded` | Show recent items |
| `LoadPopularListings` | `CommunityListingsLoaded` | Show popular items |
| `LoadNearbyListings` | `CommunityListingsLoaded` | Show nearby items |
| `LoadSimilarListings` | `CommunityListingsLoaded` | Show similar items |
| `LoadPopularSearches` | `CommunityPopularSearchesLoaded` | Show popular searches |
| `LoadRecentSearches` | `CommunityRecentSearchesLoaded` | Show recent searches |
| `RefreshListings` | Re-emits current type | Pull-to-refresh |
| Any event (loading) | `CommunityLoading` | Show loading indicator |
| Any event (error) | `CommunityError` | Show error message |

## ⚡ Performance Tips

1. **Limit Results**: Use `limit` parameter to control data size
   ```dart
   LoadFeaturedListings(limit: 10) // Good
   LoadFeaturedListings() // May return too many items
   ```

2. **Pagination**: Load data in chunks instead of all at once
   ```dart
   LoadFeaturedListings(limit: 10, page: 1)
   LoadFeaturedListings(limit: 10, page: 2) // Loads next 10
   ```

3. **Cache Images**: Use `cached_network_image` package
   ```dart
   CachedNetworkImage(imageUrl: listing.images.first)
   ```

4. **Debounce Location Updates**: Don't reload nearby listings on every location change
   ```dart
   Timer? _debounce;
   void updateLocation(LatLng location) {
     if (_debounce?.isActive ?? false) _debounce!.cancel();
     _debounce = Timer(const Duration(milliseconds: 500), () {
       context.read<CommunityBloc>().add(LoadNearbyListings(...));
     });
   }
   ```

## 🐛 Debugging

Enable debug logging by checking the console when `kDebugMode` is true. You'll see:

```
I/flutter: Fetching featured listings with limit: 10, page: null
I/flutter: Featured listings response: 200
I/flutter: Response data: {status: success, data: {...}}
```

If you encounter issues:
1. Check network connectivity
2. Verify backend is running and accessible
3. Check backend logs for errors
4. Verify API endpoints in `api_constants.dart`
5. Review response format in debug logs

## 📚 Further Reading

- Full documentation: `lib/features/community/listings/README.md`
- Implementation details: `COMMUNITY_IMPLEMENTATION_SUMMARY.md`
- Example page: `lib/features/community/listings/presentation/pages/community_listings_page.dart`

---

**Ready to use! 🎉**

