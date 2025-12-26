import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/community_listings_response.dart';
import '../repositories/community_repository.dart';

class GetSimilarListings implements UseCase<CommunityListingsResponse, SimilarListingsParams> {
  final CommunityRepository repository;

  GetSimilarListings(this.repository);

  @override
  Future<Either<Failure, CommunityListingsResponse>> call(SimilarListingsParams params) async {
    return await repository.getSimilarListings(
      listingId: params.listingId,
      limit: params.limit,
    );
  }
}

class SimilarListingsParams {
  final int listingId;
  final int? limit;

  const SimilarListingsParams({
    required this.listingId,
    this.limit,
  });
}

