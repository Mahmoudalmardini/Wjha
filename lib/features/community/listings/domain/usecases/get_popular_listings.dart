import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/community_listings_response.dart';
import '../repositories/community_repository.dart';

class GetPopularListings implements UseCase<CommunityListingsResponse, PopularListingsParams> {
  final CommunityRepository repository;

  GetPopularListings(this.repository);

  @override
  Future<Either<Failure, CommunityListingsResponse>> call(PopularListingsParams params) async {
    return await repository.getPopularListings(
      limit: params.limit,
      page: params.page,
    );
  }
}

class PopularListingsParams {
  final int? limit;
  final int? page;

  const PopularListingsParams({
    this.limit,
    this.page,
  });
}

