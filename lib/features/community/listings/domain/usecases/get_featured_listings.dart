import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/community_listings_response.dart';
import '../repositories/community_repository.dart';

class GetFeaturedListings implements UseCase<CommunityListingsResponse, FeaturedListingsParams> {
  final CommunityRepository repository;

  GetFeaturedListings(this.repository);

  @override
  Future<Either<Failure, CommunityListingsResponse>> call(FeaturedListingsParams params) async {
    return await repository.getFeaturedListings(
      limit: params.limit,
      page: params.page,
    );
  }
}

class FeaturedListingsParams {
  final int? limit;
  final int? page;

  const FeaturedListingsParams({
    this.limit,
    this.page,
  });
}

