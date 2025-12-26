import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/error/exceptions.dart';
import '../models/community_response_model.dart';
import '../models/popular_recent_search_model.dart';
import '../models/community_listing_model.dart';

abstract class CommunityRemoteDataSource {
  /// Get featured listings
  Future<CommunityResponseModel> getFeaturedListings({
    int? limit,
    int? page,
  });

  /// Get recent listings
  Future<CommunityResponseModel> getRecentListings({
    int? limit,
    int? page,
  });

  /// Get popular listings
  Future<CommunityResponseModel> getPopularListings({
    int? limit,
    int? page,
  });

  /// Get nearby listings based on location
  Future<CommunityResponseModel> getNearbyListings({
    required double lat,
    required double lng,
    double? radius,
    int? limit,
    int? page,
  });

  /// Get similar listings for a specific listing
  Future<CommunityResponseModel> getSimilarListings({
    required int listingId,
    int? limit,
  });

  /// Get popular searches
  Future<List<PopularSearchModel>> getPopularSearches();

  /// Get recent searches
  Future<List<RecentSearchModel>> getRecentSearches();
}

class CommunityRemoteDataSourceImpl implements CommunityRemoteDataSource {
  final Dio dio;

  CommunityRemoteDataSourceImpl({required this.dio});

  @override
  Future<CommunityResponseModel> getFeaturedListings({
    int? limit,
    int? page,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Fetching featured listings with limit: $limit, page: $page');
      }

      // Use real estate sale endpoint with pagination
      final response = await dio.get(
        ApiConstants.featuredListings,
        queryParameters: {
          if (limit != null) 'per_page': limit,
          if (page != null) 'page': page,
        },
      );

      if (kDebugMode) {
        debugPrint('Featured listings response: ${response.statusCode}');
        debugPrint('Response data: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Backend returns: { status: true, data: {...}, message: "..." }
        // or Laravel pagination: { data: [...], meta: {...}, links: {...} }
        Map<String, dynamic> responseData = response.data as Map<String, dynamic>;
        
        // Handle backend success response wrapper
        if (responseData['status'] == true && responseData['data'] != null) {
          responseData = responseData['data'] as Map<String, dynamic>;
        }
        
        return CommunityResponseModel.fromJson(responseData);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get featured listings',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DioException in getFeaturedListings: ${e.message}');
        debugPrint('Response: ${e.response?.data}');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      }

      throw ServerException(
        message: e.response?.data?['message'] ?? e.message ?? 'Network error occurred',
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('General exception in getFeaturedListings: $e');
      }
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<CommunityResponseModel> getRecentListings({
    int? limit,
    int? page,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Fetching recent listings with limit: $limit, page: $page');
      }

      // Use real estate sale endpoint with pagination and sort by created_at
      final response = await dio.get(
        ApiConstants.recentListings,
        queryParameters: {
          if (limit != null) 'per_page': limit,
          if (page != null) 'page': page,
          'sort': 'created_at',
          'order': 'desc',
        },
      );

      if (kDebugMode) {
        debugPrint('Recent listings response: ${response.statusCode}');
        debugPrint('Response data: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> responseData = response.data as Map<String, dynamic>;
        
        // Handle backend success response wrapper
        if (responseData['status'] == true && responseData['data'] != null) {
          responseData = responseData['data'] as Map<String, dynamic>;
        }
        
        return CommunityResponseModel.fromJson(responseData);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get recent listings',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DioException in getRecentListings: ${e.message}');
        debugPrint('Response: ${e.response?.data}');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      }

      throw ServerException(
        message: e.response?.data?['message'] ?? e.message ?? 'Network error occurred',
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('General exception in getRecentListings: $e');
      }
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<CommunityResponseModel> getPopularListings({
    int? limit,
    int? page,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Fetching popular listings with limit: $limit, page: $page');
      }

      // Use real estate sale endpoint with pagination
      // Popular could be sorted by views, ratings, or price
      final response = await dio.get(
        ApiConstants.popularListings,
        queryParameters: {
          if (limit != null) 'per_page': limit,
          if (page != null) 'page': page,
        },
      );

      if (kDebugMode) {
        debugPrint('Popular listings response: ${response.statusCode}');
        debugPrint('Response data: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> responseData = response.data as Map<String, dynamic>;
        
        // Handle backend success response wrapper
        if (responseData['status'] == true && responseData['data'] != null) {
          responseData = responseData['data'] as Map<String, dynamic>;
        }
        
        return CommunityResponseModel.fromJson(responseData);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get popular listings',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DioException in getPopularListings: ${e.message}');
        debugPrint('Response: ${e.response?.data}');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      }

      throw ServerException(
        message: e.response?.data?['message'] ?? e.message ?? 'Network error occurred',
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('General exception in getPopularListings: $e');
      }
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<CommunityResponseModel> getNearbyListings({
    required double lat,
    required double lng,
    double? radius,
    int? limit,
    int? page,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Fetching nearby listings at lat: $lat, lng: $lng, radius: $radius, limit: $limit, page: $page');
      }

      final response = await dio.get(
        ApiConstants.nearbyListings,
        queryParameters: {
          'lat': lat,
          'lan': lng, // Backend uses 'lan' not 'lng'
          if (radius != null) 'radius': radius,
          if (limit != null) 'per_page': limit,
          if (page != null) 'page': page,
        },
      );

      if (kDebugMode) {
        debugPrint('Nearby listings response: ${response.statusCode}');
        debugPrint('Response data: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> responseData = response.data as Map<String, dynamic>;
        
        // Handle backend success response wrapper
        if (responseData['status'] == true && responseData['data'] != null) {
          responseData = responseData['data'] as Map<String, dynamic>;
        }
        
        return CommunityResponseModel.fromJson(responseData);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get nearby listings',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DioException in getNearbyListings: ${e.message}');
        debugPrint('Response: ${e.response?.data}');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      }

      // Handle 404 specifically
      if (e.response?.statusCode == 404) {
        throw ServerException(
          message: 'Endpoint not found. This feature may not be available yet.',
          statusCode: 404,
        );
      }

      throw ServerException(
        message: e.response?.data?['message'] ?? e.message ?? 'Network error occurred',
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('General exception in getNearbyListings: $e');
      }
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<CommunityResponseModel> getSimilarListings({
    required int listingId,
    int? limit,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Fetching similar listings for listingId: $listingId, limit: $limit');
      }

      final endpoint = ApiConstants.similarListings.replaceAll('{id}', listingId.toString());
      
      final response = await dio.get(
        endpoint,
        queryParameters: {
          if (limit != null) 'per_page': limit,
        },
      );

      if (kDebugMode) {
        debugPrint('Similar listings response: ${response.statusCode}');
        debugPrint('Response data: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> responseData = response.data as Map<String, dynamic>;
        
        // Handle backend success response wrapper
        if (responseData['status'] == true && responseData['data'] != null) {
          responseData = responseData['data'] as Map<String, dynamic>;
        }
        
        return CommunityResponseModel.fromJson(responseData);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get similar listings',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DioException in getSimilarListings: ${e.message}');
        debugPrint('Response: ${e.response?.data}');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      }

      // Handle 404 specifically
      if (e.response?.statusCode == 404) {
        throw ServerException(
          message: 'Endpoint not found. This feature may not be available yet.',
          statusCode: 404,
        );
      }

      throw ServerException(
        message: e.response?.data?['message'] ?? e.message ?? 'Network error occurred',
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('General exception in getSimilarListings: $e');
      }
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<PopularSearchModel>> getPopularSearches() async {
    try {
      if (kDebugMode) {
        debugPrint('Fetching popular searches');
      }

      final response = await dio.get(ApiConstants.popularSearches);

      if (kDebugMode) {
        debugPrint('Popular searches response: ${response.statusCode}');
        debugPrint('Response data: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Handle different response formats
        dynamic listData = response.data;
        
        // If response has 'data' wrapper, extract it
        if (listData is Map<String, dynamic>) {
          listData = listData['data'] ?? listData['searches'] ?? [];
        }

        if (listData is List) {
          return listData
              .where((item) => item is Map<String, dynamic>)
              .map((item) => PopularSearchModel.fromJson(item as Map<String, dynamic>))
              .toList();
        } else {
          throw ServerException(
            message: 'Invalid response format from server',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get popular searches',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DioException in getPopularSearches: ${e.message}');
        debugPrint('Response: ${e.response?.data}');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      }

      // Handle 404 specifically
      if (e.response?.statusCode == 404) {
        throw ServerException(
          message: 'Endpoint not found. This feature may not be available yet.',
          statusCode: 404,
        );
      }

      throw ServerException(
        message: e.response?.data?['message'] ?? e.message ?? 'Network error occurred',
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('General exception in getPopularSearches: $e');
      }
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<RecentSearchModel>> getRecentSearches() async {
    try {
      if (kDebugMode) {
        debugPrint('Fetching recent searches');
      }

      final response = await dio.get(ApiConstants.recentSearches);

      if (kDebugMode) {
        debugPrint('Recent searches response: ${response.statusCode}');
        debugPrint('Response data: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Handle different response formats
        dynamic listData = response.data;
        
        // If response has 'data' wrapper, extract it
        if (listData is Map<String, dynamic>) {
          listData = listData['data'] ?? listData['searches'] ?? [];
        }

        if (listData is List) {
          return listData
              .where((item) => item is Map<String, dynamic>)
              .map((item) => RecentSearchModel.fromJson(item as Map<String, dynamic>))
              .toList();
        } else {
          throw ServerException(
            message: 'Invalid response format from server',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get recent searches',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DioException in getRecentSearches: ${e.message}');
        debugPrint('Response: ${e.response?.data}');
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      }

      // Handle 404 specifically
      if (e.response?.statusCode == 404) {
        throw ServerException(
          message: 'Endpoint not found. This feature may not be available yet.',
          statusCode: 404,
        );
      }

      throw ServerException(
        message: e.response?.data?['message'] ?? e.message ?? 'Network error occurred',
        statusCode: e.response?.statusCode ?? 500,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('General exception in getRecentSearches: $e');
      }
      throw ServerException(message: e.toString());
    }
  }

}

