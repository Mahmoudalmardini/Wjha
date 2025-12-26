import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/community_listings_response.dart';
import '../repositories/community_repository.dart';

class GetNearbyListings implements UseCase<CommunityListingsResponse, NearbyListingsParams> {
  final CommunityRepository repository;

  GetNearbyListings(this.repository);

  @override
  Future<Either<Failure, CommunityListingsResponse>> call(NearbyListingsParams params) async {
    return await repository.getNearbyListings(
      lat: params.lat,
      lng: params.lng,
      radius: params.radius,
      limit: params.limit,
      page: params.page,
    );
  }
}

class NearbyListingsParams {
  final double lat;
  final double lng;
  final double? radius;
  final int? limit;
  final int? page;

  const NearbyListingsParams({
    required this.lat,
    required this.lng,
    this.radius,
    this.limit,
    this.page,
  });
}

