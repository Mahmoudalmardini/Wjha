import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../entities/community_listings_response.dart';
import '../entities/popular_recent_search.dart';

abstract class CommunityRepository {
  /// Get featured listings
  Future<Either<Failure, CommunityListingsResponse>> getFeaturedListings({
    int? limit,
    int? page,
  });

  /// Get recent listings
  Future<Either<Failure, CommunityListingsResponse>> getRecentListings({
    int? limit,
    int? page,
  });

  /// Get popular listings
  Future<Either<Failure, CommunityListingsResponse>> getPopularListings({
    int? limit,
    int? page,
  });

  /// Get nearby listings based on location
  Future<Either<Failure, CommunityListingsResponse>> getNearbyListings({
    required double lat,
    required double lng,
    double? radius,
    int? limit,
    int? page,
  });

  /// Get similar listings for a specific listing
  Future<Either<Failure, CommunityListingsResponse>> getSimilarListings({
    required int listingId,
    int? limit,
  });

  /// Get popular searches
  Future<Either<Failure, List<PopularSearch>>> getPopularSearches();

  /// Get recent searches
  Future<Either<Failure, List<RecentSearch>>> getRecentSearches();
}

