import 'package:equatable/equatable.dart';

abstract class CommunityEvent extends Equatable {
  const CommunityEvent();

  @override
  List<Object?> get props => [];
}

class LoadFeaturedListings extends CommunityEvent {
  final int? limit;
  final int? page;

  const LoadFeaturedListings({
    this.limit,
    this.page,
  });

  @override
  List<Object?> get props => [limit, page];
}

class LoadRecentListings extends CommunityEvent {
  final int? limit;
  final int? page;

  const LoadRecentListings({
    this.limit,
    this.page,
  });

  @override
  List<Object?> get props => [limit, page];
}

class LoadPopularListings extends CommunityEvent {
  final int? limit;
  final int? page;

  const LoadPopularListings({
    this.limit,
    this.page,
  });

  @override
  List<Object?> get props => [limit, page];
}

class LoadNearbyListings extends CommunityEvent {
  final double lat;
  final double lng;
  final double? radius;
  final int? limit;
  final int? page;

  const LoadNearbyListings({
    required this.lat,
    required this.lng,
    this.radius,
    this.limit,
    this.page,
  });

  @override
  List<Object?> get props => [lat, lng, radius, limit, page];
}

class LoadSimilarListings extends CommunityEvent {
  final int listingId;
  final int? limit;

  const LoadSimilarListings({
    required this.listingId,
    this.limit,
  });

  @override
  List<Object?> get props => [listingId, limit];
}

class LoadPopularSearches extends CommunityEvent {
  const LoadPopularSearches();
}

class LoadRecentSearches extends CommunityEvent {
  const LoadRecentSearches();
}

class RefreshListings extends CommunityEvent {
  const RefreshListings();
}

