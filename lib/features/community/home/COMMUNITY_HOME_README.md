# Community Home Page

## Overview
The Community Home Page is a feature-rich screen that displays various listings, categories, banners, and action buttons. It follows the app's architecture using BLoC state management and ScreenUtil for responsive design.

## Architecture

### Directory Structure
```
lib/features/community/
├── home/
│   └── presentation/
│       ├── pages/
│       │   └── community_home_page.dart
│       └── widgets/
│           ├── community_header.dart
│           ├── community_section_title.dart
│           ├── community_listing_card.dart
│           ├── community_category_item.dart
│           ├── community_banner.dart
│           └── community_action_button.dart
├── listings/
│   ├── data/
│   ├── domain/
│   └── presentation/
│       └── bloc/
│           ├── community_bloc.dart
│           ├── community_event.dart
│           └── community_state.dart
```

## Features

### 1. **Header Section**
- Search button that navigates to the search page
- Tab switcher between "Community" and "Shopping" sections
- Responsive design using ScreenUtil

### 2. **Featured Listings (Best Offers 2025)**
- Displays featured listings from the backend
- Horizontal scrollable list
- Uses BLoC to manage state
- Shows loading, error, and empty states
- Cards display image, title, price, and location

### 3. **Recent Listings**
- Displays the most recent listings
- Same card design as featured listings
- Auto-refresh capability

### 4. **Popular Listings (Highest Rated)**
- Displays popular/highest-rated listings
- Same functionality as other listing sections

### 5. **Categories Section**
- Three main categories:
  - Real Estate for Rent
  - Real Estate for Sale
  - Services
- Tappable circular icons with labels

### 6. **Promotional Banners**
- **Small Banner**: "Request Your Property Now"
- **Twin Banners**: Electronics offers & Winter sale
- **Wide Banner**: Fashion discount (60% off)
- All banners are tappable with navigation support

### 7. **Action Buttons**
- Job Application (Red)
- Job Opportunity (Grey)
- Calls (Green)

### 8. **Bottom Navigation**
- Home (selected by default)
- Favorites
- Notifications
- My Account
- Center FAB for adding new listings

## BLoC State Management

### Events
```dart
LoadFeaturedListings(limit: 5)  // Load featured listings
LoadRecentListings(limit: 5)    // Load recent listings
LoadPopularListings(limit: 5)   // Load popular listings
RefreshListings()                // Refresh current listings
```

### States
- `CommunityInitial` - Initial state
- `CommunityLoading` - Loading data
- `CommunityListingsLoaded` - Data loaded successfully
- `CommunityLoadingMore` - Loading more items (pagination)
- `CommunityError` - Error occurred

## Usage

### Navigation
To navigate to the Community Home Page:

```dart
Navigator.pushNamed(context, '/community-home');
```

Or with BLoC Provider:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => BlocProvider(
      create: (_) => di.sl<CommunityBloc>(),
      child: const CommunityHomePage(),
    ),
  ),
);
```

### Initialization
The page automatically loads data on initialization:
```dart
@override
void initState() {
  super.initState();
  _loadCommunityData();
}

void _loadCommunityData() {
  context.read<CommunityBloc>().add(const LoadFeaturedListings(limit: 5));
  context.read<CommunityBloc>().add(const LoadRecentListings(limit: 5));
  context.read<CommunityBloc>().add(const LoadPopularListings(limit: 5));
}
```

### Pull to Refresh
The page supports pull-to-refresh:
```dart
RefreshIndicator(
  onRefresh: () async {
    _loadCommunityData();
  },
  child: CustomScrollView(...),
)
```

## Widget Components

### 1. CommunityHeader
Displays search button and tab switcher.

```dart
CommunityHeader(
  selectedTab: _selectedTab,
  onTabChanged: (index) {
    setState(() {
      _selectedTab = index;
    });
  },
  onSearchTap: () {
    Navigator.pushNamed(context, '/search');
  },
)
```

### 2. CommunitySectionTitle
Reusable section header with icon and title.

```dart
CommunitySectionTitle(
  title: 'افضل عروض 2025',
  icon: Icons.flash_on,
  iconColor: Colors.amber,
  onTap: () {
    // Navigate to full list
  },
)
```

### 3. CommunityListingCard
Displays individual listing with image, title, price, and location.

```dart
CommunityListingCard(
  listing: listing,
  onTap: () {
    // Navigate to listing details
  },
)
```

### 4. CommunityCategoryItem
Circular category button with icon and label.

```dart
CommunityCategoryItem(
  title: 'عقار للايجار',
  icon: Icons.home_work_outlined,
  onTap: () {
    // Navigate to category
  },
)
```

### 5. CommunityBanner
Promotional banner with image, title, and optional button.

```dart
CommunityBanner(
  title: 'عروض على الهواتف والالكترونيات',
  color: Colors.blue.shade800,
  imageUrl: 'https://example.com/image.jpg',
  height: 250.h,
  hasButton: true,
  buttonText: 'استكشف',
  onTap: () {
    // Navigate to promotion
  },
)
```

### 6. CommunityActionButton
Large action button for jobs and calls.

```dart
CommunityActionButton(
  title: 'طلب توظيف',
  icon: Icons.cases_outlined,
  color: AppColors.primaryColor,
  onTap: () {
    // Navigate to job application
  },
)
```

## Responsive Design

All dimensions use ScreenUtil for responsive design:
- `.w` - Width scaling
- `.h` - Height scaling
- `.sp` - Font size scaling
- `.r` - Border radius scaling

Example:
```dart
SizedBox(height: 16.h)  // Responsive height
Text(
  'Title',
  style: TextStyle(fontSize: 14.sp),  // Responsive font size
)
Container(
  width: 150.w,  // Responsive width
  borderRadius: BorderRadius.circular(12.r),  // Responsive border radius
)
```

## API Integration

The page connects to the backend using these endpoints:
- `/api/v1/realestates-sale` - Featured, recent, and popular listings
- Backend returns paginated results with Laravel format

### Response Format
```json
{
  "status": true,
  "data": {
    "data": [ /* array of listings */ ],
    "meta": {
      "current_page": 1,
      "last_page": 5,
      "per_page": 15,
      "total": 67
    },
    "links": {
      "next": "url",
      "prev": null
    }
  },
  "message": "Success"
}
```

## Error Handling

The page handles various error states:
1. **Loading State**: Shows CircularProgressIndicator
2. **Empty State**: Shows "No items available" message
3. **Error State**: Shows error message with red text
4. **Network Error**: Handled by BLoC with user-friendly messages

## Customization

### Changing Colors
Update colors in `lib/core/theme/app_colors.dart`:
```dart
static const Color primaryColor = Color(0xFFFD5657);
```

### Changing Limits
Modify the limit parameter when loading data:
```dart
context.read<CommunityBloc>().add(const LoadFeaturedListings(limit: 10));
```

### Adding New Sections
1. Create a new widget component
2. Add it to the CustomScrollView's slivers
3. Optionally create a new BLoC event if data needs to be fetched

## Testing

Test the community home page:
1. Ensure backend is running
2. Navigate to the page: `Navigator.pushNamed(context, '/community-home')`
3. Pull down to refresh
4. Tap on listings to navigate
5. Test each category and banner

## Dependencies

Required packages:
- `flutter_bloc: ^8.1.6`
- `flutter_screenutil: ^5.9.3`
- `cached_network_image: ^3.3.0`
- `equatable: ^2.0.5`

## Notes

1. **RTL Support**: The app uses RTL (Right-to-Left) layout for Arabic
2. **Images**: Uses CachedNetworkImage for efficient image loading and caching
3. **Navigation**: All tap events have navigation placeholders - implement based on your routing needs
4. **BLoC Provider**: Community BLoC must be provided at a higher level or on navigation
5. **Backend Connection**: Ensure the backend is running and accessible on the configured base URL

## Next Steps

1. Implement listing details page
2. Add pagination support for "Load More" functionality
3. Implement category filtering
4. Add favorites functionality
5. Implement notification system
6. Add user profile integration

