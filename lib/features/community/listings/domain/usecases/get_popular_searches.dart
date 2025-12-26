import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/popular_recent_search.dart';
import '../repositories/community_repository.dart';

class GetPopularSearches implements UseCase<List<PopularSearch>, NoParams> {
  final CommunityRepository repository;

  GetPopularSearches(this.repository);

  @override
  Future<Either<Failure, List<PopularSearch>>> call(NoParams params) async {
    return await repository.getPopularSearches();
  }
}

