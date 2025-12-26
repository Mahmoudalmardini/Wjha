import 'package:equatable/equatable.dart';
import 'community_listing.dart';

class CommunityListingsResponse extends Equatable {
  final List<CommunityListing> listings;
  final int? currentPage;
  final int? lastPage;
  final int? perPage;
  final int? total;
  final String? nextPageUrl;
  final String? prevPageUrl;

  const CommunityListingsResponse({
    required this.listings,
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
    this.nextPageUrl,
    this.prevPageUrl,
  });

  @override
  List<Object?> get props => [
        listings,
        currentPage,
        lastPage,
        perPage,
        total,
        nextPageUrl,
        prevPageUrl,
      ];
}

