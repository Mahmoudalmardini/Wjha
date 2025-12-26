import 'package:dartz/dartz.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/entities/community_listings_response.dart';
import '../../domain/entities/popular_recent_search.dart';
import '../../domain/repositories/community_repository.dart';
import '../datasources/community_remote_datasource.dart';
import '../models/community_response_model.dart';
import '../models/popular_recent_search_model.dart';

class CommunityRepositoryImpl implements CommunityRepository {
  final CommunityRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CommunityRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, CommunityListingsResponse>> getFeaturedListings({
    int? limit,
    int? page,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final CommunityResponseModel model = await remoteDataSource.getFeaturedListings(
          limit: limit,
          page: page,
        );
        return Right(model.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(ConnectionFailure(
        message: 'No internet connection. Please check your connection.',
      ));
    }
  }

  @override
  Future<Either<Failure, CommunityListingsResponse>> getRecentListings({
    int? limit,
    int? page,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final CommunityResponseModel model = await remoteDataSource.getRecentListings(
          limit: limit,
          page: page,
        );
        return Right(model.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(ConnectionFailure(
        message: 'No internet connection. Please check your connection.',
      ));
    }
  }

  @override
  Future<Either<Failure, CommunityListingsResponse>> getPopularListings({
    int? limit,
    int? page,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final CommunityResponseModel model = await remoteDataSource.getPopularListings(
          limit: limit,
          page: page,
        );
        return Right(model.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(ConnectionFailure(
        message: 'No internet connection. Please check your connection.',
      ));
    }
  }

  @override
  Future<Either<Failure, CommunityListingsResponse>> getNearbyListings({
    required double lat,
    required double lng,
    double? radius,
    int? limit,
    int? page,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final CommunityResponseModel model = await remoteDataSource.getNearbyListings(
          lat: lat,
          lng: lng,
          radius: radius,
          limit: limit,
          page: page,
        );
        return Right(model.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(ConnectionFailure(
        message: 'No internet connection. Please check your connection.',
      ));
    }
  }

  @override
  Future<Either<Failure, CommunityListingsResponse>> getSimilarListings({
    required int listingId,
    int? limit,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final CommunityResponseModel model = await remoteDataSource.getSimilarListings(
          listingId: listingId,
          limit: limit,
        );
        return Right(model.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(ConnectionFailure(
        message: 'No internet connection. Please check your connection.',
      ));
    }
  }

  @override
  Future<Either<Failure, List<PopularSearch>>> getPopularSearches() async {
    if (await networkInfo.isConnected) {
      try {
        final List<PopularSearchModel> models = await remoteDataSource.getPopularSearches();
        return Right(models.map((model) => model.toEntity()).toList());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(ConnectionFailure(
        message: 'No internet connection. Please check your connection.',
      ));
    }
  }

  @override
  Future<Either<Failure, List<RecentSearch>>> getRecentSearches() async {
    if (await networkInfo.isConnected) {
      try {
        final List<RecentSearchModel> models = await remoteDataSource.getRecentSearches();
        return Right(models.map((model) => model.toEntity()).toList());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(ConnectionFailure(
        message: 'No internet connection. Please check your connection.',
      ));
    }
  }
}

