import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_featured_listings.dart';
import '../../domain/usecases/get_recent_listings.dart';
import '../../domain/usecases/get_popular_listings.dart';
import '../../domain/usecases/get_nearby_listings.dart';
import '../../domain/usecases/get_similar_listings.dart';
import '../../domain/usecases/get_popular_searches.dart';
import '../../domain/usecases/get_recent_searches.dart';
import '../../domain/entities/community_listings_response.dart';
import '../../domain/entities/community_listing.dart';
import '../../../../../core/usecases/usecase.dart';
import 'community_event.dart';
import 'community_state.dart';

class CommunityBloc extends Bloc<CommunityEvent, CommunityState> {
  final GetFeaturedListings getFeaturedListings;
  final GetRecentListings getRecentListings;
  final GetPopularListings getPopularListings;
  final GetNearbyListings getNearbyListings;
  final GetSimilarListings getSimilarListings;
  final GetPopularSearches getPopularSearches;
  final GetRecentSearches getRecentSearches;

  CommunityBloc({
    required this.getFeaturedListings,
    required this.getRecentListings,
    required this.getPopularListings,
    required this.getNearbyListings,
    required this.getSimilarListings,
    required this.getPopularSearches,
    required this.getRecentSearches,
  }) : super(const CommunityInitial()) {
    on<LoadFeaturedListings>(_onLoadFeaturedListings);
    on<LoadRecentListings>(_onLoadRecentListings);
    on<LoadPopularListings>(_onLoadPopularListings);
    on<LoadNearbyListings>(_onLoadNearbyListings);
    on<LoadSimilarListings>(_onLoadSimilarListings);
    on<LoadPopularSearches>(_onLoadPopularSearches);
    on<LoadRecentSearches>(_onLoadRecentSearches);
    on<RefreshListings>(_onRefreshListings);
  }

  Future<void> _onLoadFeaturedListings(
    LoadFeaturedListings event,
    Emitter<CommunityState> emit,
  ) async {
    // Show loading more state if we're loading a page > 1
    if (event.page != null && event.page! > 1 && state is CommunityListingsLoaded) {
      emit(CommunityLoadingMore(
        currentResponse: (state as CommunityListingsLoaded).response,
        listingType: 'featured',
      ));
    } else {
      emit(const CommunityLoading());
    }

    final result = await getFeaturedListings(
      FeaturedListingsParams(
        limit: event.limit,
        page: event.page,
      ),
    );

    result.fold(
      (failure) => emit(CommunityError(message: failure.message)),
      (response) {
        // If loading more, merge with existing listings
        if (state is CommunityLoadingMore) {
          final currentState = state as CommunityLoadingMore;
          final mergedListings = [
            ...currentState.currentResponse.listings,
            ...response.listings,
          ];
          
          emit(CommunityListingsLoaded(
            response: response.copyWith(listings: mergedListings),
            listingType: 'featured',
          ));
        } else {
          emit(CommunityListingsLoaded(
            response: response,
            listingType: 'featured',
          ));
        }
      },
    );
  }

  Future<void> _onLoadRecentListings(
    LoadRecentListings event,
    Emitter<CommunityState> emit,
  ) async {
    if (event.page != null && event.page! > 1 && state is CommunityListingsLoaded) {
      emit(CommunityLoadingMore(
        currentResponse: (state as CommunityListingsLoaded).response,
        listingType: 'recent',
      ));
    } else {
      emit(const CommunityLoading());
    }

    final result = await getRecentListings(
      RecentListingsParams(
        limit: event.limit,
        page: event.page,
      ),
    );

    result.fold(
      (failure) => emit(CommunityError(message: failure.message)),
      (response) {
        if (state is CommunityLoadingMore) {
          final currentState = state as CommunityLoadingMore;
          final mergedListings = [
            ...currentState.currentResponse.listings,
            ...response.listings,
          ];
          
          emit(CommunityListingsLoaded(
            response: response.copyWith(listings: mergedListings),
            listingType: 'recent',
          ));
        } else {
          emit(CommunityListingsLoaded(
            response: response,
            listingType: 'recent',
          ));
        }
      },
    );
  }

  Future<void> _onLoadPopularListings(
    LoadPopularListings event,
    Emitter<CommunityState> emit,
  ) async {
    if (event.page != null && event.page! > 1 && state is CommunityListingsLoaded) {
      emit(CommunityLoadingMore(
        currentResponse: (state as CommunityListingsLoaded).response,
        listingType: 'popular',
      ));
    } else {
      emit(const CommunityLoading());
    }

    final result = await getPopularListings(
      PopularListingsParams(
        limit: event.limit,
        page: event.page,
      ),
    );

    result.fold(
      (failure) => emit(CommunityError(message: failure.message)),
      (response) {
        if (state is CommunityLoadingMore) {
          final currentState = state as CommunityLoadingMore;
          final mergedListings = [
            ...currentState.currentResponse.listings,
            ...response.listings,
          ];
          
          emit(CommunityListingsLoaded(
            response: response.copyWith(listings: mergedListings),
            listingType: 'popular',
          ));
        } else {
          emit(CommunityListingsLoaded(
            response: response,
            listingType: 'popular',
          ));
        }
      },
    );
  }

  Future<void> _onLoadNearbyListings(
    LoadNearbyListings event,
    Emitter<CommunityState> emit,
  ) async {
    if (event.page != null && event.page! > 1 && state is CommunityListingsLoaded) {
      emit(CommunityLoadingMore(
        currentResponse: (state as CommunityListingsLoaded).response,
        listingType: 'nearby',
      ));
    } else {
      emit(const CommunityLoading());
    }

    final result = await getNearbyListings(
      NearbyListingsParams(
        lat: event.lat,
        lng: event.lng,
        radius: event.radius,
        limit: event.limit,
        page: event.page,
      ),
    );

    result.fold(
      (failure) => emit(CommunityError(message: failure.message)),
      (response) {
        if (state is CommunityLoadingMore) {
          final currentState = state as CommunityLoadingMore;
          final mergedListings = [
            ...currentState.currentResponse.listings,
            ...response.listings,
          ];
          
          emit(CommunityListingsLoaded(
            response: response.copyWith(listings: mergedListings),
            listingType: 'nearby',
          ));
        } else {
          emit(CommunityListingsLoaded(
            response: response,
            listingType: 'nearby',
          ));
        }
      },
    );
  }

  Future<void> _onLoadSimilarListings(
    LoadSimilarListings event,
    Emitter<CommunityState> emit,
  ) async {
    emit(const CommunityLoading());

    final result = await getSimilarListings(
      SimilarListingsParams(
        listingId: event.listingId,
        limit: event.limit,
      ),
    );

    result.fold(
      (failure) => emit(CommunityError(message: failure.message)),
      (response) => emit(CommunityListingsLoaded(
        response: response,
        listingType: 'similar',
      )),
    );
  }

  Future<void> _onLoadPopularSearches(
    LoadPopularSearches event,
    Emitter<CommunityState> emit,
  ) async {
    emit(const CommunityLoading());

    final result = await getPopularSearches(NoParams());

    result.fold(
      (failure) => emit(CommunityError(message: failure.message)),
      (searches) => emit(CommunityPopularSearchesLoaded(searches: searches)),
    );
  }

  Future<void> _onLoadRecentSearches(
    LoadRecentSearches event,
    Emitter<CommunityState> emit,
  ) async {
    emit(const CommunityLoading());

    final result = await getRecentSearches(NoParams());

    result.fold(
      (failure) => emit(CommunityError(message: failure.message)),
      (searches) => emit(CommunityRecentSearchesLoaded(searches: searches)),
    );
  }

  Future<void> _onRefreshListings(
    RefreshListings event,
    Emitter<CommunityState> emit,
  ) async {
    // If we have a current state with listings, reload them
    if (state is CommunityListingsLoaded) {
      final currentState = state as CommunityListingsLoaded;
      
      // Reload based on the current listing type
      switch (currentState.listingType) {
        case 'featured':
          add(const LoadFeaturedListings());
          break;
        case 'recent':
          add(const LoadRecentListings());
          break;
        case 'popular':
          add(const LoadPopularListings());
          break;
        default:
          emit(const CommunityInitial());
      }
    } else {
      emit(const CommunityInitial());
    }
  }
}

// Extension to add copyWith to CommunityListingsResponse
extension CommunityListingsResponseExtension on CommunityListingsResponse {
  CommunityListingsResponse copyWith({
    List<CommunityListing>? listings,
    int? currentPage,
    int? lastPage,
    int? perPage,
    int? total,
    String? nextPageUrl,
    String? prevPageUrl,
  }) {
    return CommunityListingsResponse(
      listings: listings ?? this.listings,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      perPage: perPage ?? this.perPage,
      total: total ?? this.total,
      nextPageUrl: nextPageUrl ?? this.nextPageUrl,
      prevPageUrl: prevPageUrl ?? this.prevPageUrl,
    );
  }
}

