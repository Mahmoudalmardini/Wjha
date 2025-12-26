import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/popular_recent_search.dart';
import '../repositories/community_repository.dart';

class GetRecentSearches implements UseCase<List<RecentSearch>, NoParams> {
  final CommunityRepository repository;

  GetRecentSearches(this.repository);

  @override
  Future<Either<Failure, List<RecentSearch>>> call(NoParams params) async {
    return await repository.getRecentSearches();
  }
}

