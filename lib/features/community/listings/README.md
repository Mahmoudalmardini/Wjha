# Community Listings Feature

## Overview

This feature module provides a comprehensive implementation of community listings functionality following Clean Architecture principles. It supports fetching and displaying various types of listings (featured, recent, popular, nearby, similar) and search-related data.

## Architecture

The module follows Clean Architecture with three layers:

```
community/listings/
├── data/           # Data Layer - API communication & models
├── domain/         # Domain Layer - Business logic & entities
└── presentation/   # Presentation Layer - UI & state management
```

## Features

### Endpoints Implemented

1. **Featured Listings** - `GET /api/community/featured-listings`
2. **Recent Listings** - `GET /api/community/recent-listings`
3. **Popular Listings** - `GET /api/community/popular-listings`
4. **Nearby Listings** - `GET /api/community/nearby-listings`
5. **Similar Listings** - `GET /api/listings/{id}/similar`
6. **Popular Searches** - `GET /api/search/popular`
7. **Recent Searches** - `GET /api/search/recent`

### Key Features

- ✅ Null-safe implementation throughout
- ✅ Comprehensive error handling
- ✅ Connection timeout handling
- ✅ Pagination support
- ✅ Response transformation (backend format → Flutter format)
- ✅ Debug logging for troubleshooting
- ✅ Network connectivity checks
- ✅ BLoC pattern for state management
- ✅ Dependency injection via GetIt

## Usage

### 1. Basic Usage with BLoC

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_bloc.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_event.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_state.dart';
import 'package:wejha/injection_container.dart' as di;

class MyListingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<CommunityBloc>()
        ..add(const LoadFeaturedListings(limit: 10)),
      child: BlocBuilder<CommunityBloc, CommunityState>(
        builder: (context, state) {
          if (state is CommunityLoading) {
            return CircularProgressIndicator();
          }
          
          if (state is CommunityError) {
            return Text('Error: ${state.message}');
          }
          
          if (state is CommunityListingsLoaded) {
            return ListView.builder(
              itemCount: state.response.listings.length,
              itemBuilder: (context, index) {
                final listing = state.response.listings[index];
                return ListTile(
                  title: Text(listing.title),
                  subtitle: Text(listing.description ?? ''),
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

### 2. Loading Different Listing Types

```dart
// Load featured listings
context.read<CommunityBloc>().add(
  const LoadFeaturedListings(limit: 10, page: 1),
);

// Load recent listings
context.read<CommunityBloc>().add(
  const LoadRecentListings(limit: 10, page: 1),
);

// Load popular listings
context.read<CommunityBloc>().add(
  const LoadPopularListings(limit: 10, page: 1),
);

// Load nearby listings (requires location)
context.read<CommunityBloc>().add(
  const LoadNearbyListings(
    lat: 31.5,
    lng: 34.5,
    radius: 10.0,  // km
    limit: 10,
  ),
);

// Load similar listings (requires listing ID)
context.read<CommunityBloc>().add(
  const LoadSimilarListings(
    listingId: 123,
    limit: 10,
  ),
);
```

### 3. Loading Search Data

```dart
// Load popular searches
context.read<CommunityBloc>().add(const LoadPopularSearches());

// Load recent searches
context.read<CommunityBloc>().add(const LoadRecentSearches());
```

### 4. Pagination

The module supports pagination for all listing endpoints:

```dart
// Load first page
context.read<CommunityBloc>().add(
  const LoadFeaturedListings(limit: 10, page: 1),
);

// Load next page (will merge with existing listings)
context.read<CommunityBloc>().add(
  const LoadFeaturedListings(limit: 10, page: 2),
);
```

### 5. Refresh Listings

```dart
context.read<CommunityBloc>().add(const RefreshListings());
```

## Data Models

### CommunityListing

Main entity representing a listing:

```dart
class CommunityListing {
  final int id;
  final String title;
  final String? description;
  final double? price;
  final String? priceType;
  final String? currency;
  final String? phoneNumber;
  final String? purpose;
  final int? subcategoryId;
  final double? lat;
  final double? lng;
  final String? city;
  final String? area;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> images;
  final Map<String, dynamic>? metadata;
}
```

### CommunityListingsResponse

Response wrapper with pagination:

```dart
class CommunityListingsResponse {
  final List<CommunityListing> listings;
  final int? currentPage;
  final int? lastPage;
  final int? perPage;
  final int? total;
  final String? nextPageUrl;
  final String? prevPageUrl;
}
```

### PopularSearch & RecentSearch

Search tracking entities:

```dart
class PopularSearch {
  final String query;
  final int count;
  final String? category;
}

class RecentSearch {
  final String query;
  final DateTime timestamp;
  final String? category;
}
```

## States

### CommunityState Hierarchy

```dart
- CommunityInitial          // Initial state
- CommunityLoading          // Loading data
- CommunityListingsLoaded   // Listings loaded successfully
- CommunityPopularSearchesLoaded  // Popular searches loaded
- CommunityRecentSearchesLoaded   // Recent searches loaded
- CommunityError            // Error occurred
- CommunityLoadingMore      // Loading more items (pagination)
```

## Error Handling

The module includes comprehensive error handling:

1. **Connection Timeouts** - Detected and handled with user-friendly messages
2. **Server Errors** - HTTP status codes (500, 404, etc.) are caught
3. **Network Errors** - No internet connection is detected
4. **Validation Errors** - 422 responses are handled
5. **Null Safety** - All responses are validated before parsing

### Example Error Handling

```dart
BlocBuilder<CommunityBloc, CommunityState>(
  builder: (context, state) {
    if (state is CommunityError) {
      return Column(
        children: [
          Text('Error: ${state.message}'),
          ElevatedButton(
            onPressed: () {
              context.read<CommunityBloc>().add(
                const LoadFeaturedListings(),
              );
            },
            child: Text('Retry'),
          ),
        ],
      );
    }
    // ... other states
  },
);
```

## Response Transformation

The module handles various backend response formats:

```dart
// Backend format:
{
  "status": "success",
  "data": {
    "data": [...],  // or "listings" or "items"
    "current_page": 1,
    "last_page": 10,
    ...
  },
  "message": "Success"
}

// Transformed to:
CommunityListingsResponse(
  listings: [...],
  currentPage: 1,
  lastPage: 10,
  ...
)
```

## Testing the Feature

Use the example page provided at:
`lib/features/community/listings/presentation/pages/community_listings_page.dart`

To navigate to it:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => CommunityListingsPage(),
  ),
);
```

## Debug Logging

The module includes debug logging. When running in debug mode, you'll see logs like:

```
I/flutter: Fetching featured listings with limit: 10, page: 1
I/flutter: Featured listings response: 200
I/flutter: Response data: {...}
```

## Dependencies

This module relies on:

- `dio` - HTTP client
- `flutter_bloc` - State management
- `dartz` - Functional programming (Either type)
- `equatable` - Value equality
- `get_it` - Dependency injection
- `internet_connection_checker` - Network connectivity

## Best Practices

1. **Always handle all states** in your UI (Loading, Error, Loaded)
2. **Use pagination** for large datasets
3. **Handle errors gracefully** with retry options
4. **Show loading indicators** during data fetch
5. **Validate location data** before calling nearby listings
6. **Cache data locally** (not implemented yet - can be added)

## Future Enhancements

Possible improvements:

- [ ] Local caching with Hive/SQLite
- [ ] Pull-to-refresh functionality
- [ ] Infinite scroll pagination
- [ ] Favorite/bookmark listings
- [ ] Filter and sort options
- [ ] Offline mode support
- [ ] Image caching and optimization

## Troubleshooting

### Issue: Connection timeout

**Solution**: Check your network connection and ensure the backend server is running and accessible at the configured IP address.

### Issue: Null type error

**Solution**: The module includes comprehensive null safety. If you encounter null errors, check that the backend is returning valid data in the expected format.

### Issue: Empty listings

**Solution**: Ensure the backend has data seeded. Check the backend logs for any errors.

### Issue: Images not loading

**Solution**: Ensure image URLs are properly formatted. The module attempts to handle various image URL formats, but they must be valid HTTP/HTTPS URLs.

## Support

For issues or questions, refer to the main project documentation or contact the development team.

