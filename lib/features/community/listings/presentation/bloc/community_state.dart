import 'package:equatable/equatable.dart';
import '../../domain/entities/community_listings_response.dart';
import '../../domain/entities/popular_recent_search.dart';

abstract class CommunityState extends Equatable {
  const CommunityState();

  @override
  List<Object?> get props => [];
}

class CommunityInitial extends CommunityState {
  const CommunityInitial();
}

class CommunityLoading extends CommunityState {
  const CommunityLoading();
}

class CommunityListingsLoaded extends CommunityState {
  final CommunityListingsResponse response;
  final String listingType;

  const CommunityListingsLoaded({
    required this.response,
    required this.listingType,
  });

  @override
  List<Object?> get props => [response, listingType];
}

class CommunityPopularSearchesLoaded extends CommunityState {
  final List<PopularSearch> searches;

  const CommunityPopularSearchesLoaded({required this.searches});

  @override
  List<Object?> get props => [searches];
}

class CommunityRecentSearchesLoaded extends CommunityState {
  final List<RecentSearch> searches;

  const CommunityRecentSearchesLoaded({required this.searches});

  @override
  List<Object?> get props => [searches];
}

class CommunityError extends CommunityState {
  final String message;

  const CommunityError({required this.message});

  @override
  List<Object?> get props => [message];
}

// State for pagination loading
class CommunityLoadingMore extends CommunityState {
  final CommunityListingsResponse currentResponse;
  final String listingType;

  const CommunityLoadingMore({
    required this.currentResponse,
    required this.listingType,
  });

  @override
  List<Object?> get props => [currentResponse, listingType];
}

