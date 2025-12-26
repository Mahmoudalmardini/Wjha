import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/community_listings_response.dart';
import '../repositories/community_repository.dart';

class GetRecentListings implements UseCase<CommunityListingsResponse, RecentListingsParams> {
  final CommunityRepository repository;

  GetRecentListings(this.repository);

  @override
  Future<Either<Failure, CommunityListingsResponse>> call(RecentListingsParams params) async {
    return await repository.getRecentListings(
      limit: params.limit,
      page: params.page,
    );
  }
}

class RecentListingsParams {
  final int? limit;
  final int? page;

  const RecentListingsParams({
    this.limit,
    this.page,
  });
}

