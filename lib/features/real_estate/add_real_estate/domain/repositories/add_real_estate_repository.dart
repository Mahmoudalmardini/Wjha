import 'package:dartz/dartz.dart';
import 'package:wejha/core/error/failures.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_params.dart';

abstract class AddRealEstateRepository {
  Future<Either<Failure, void>> addRealEstate(RealEstateParams params);
}

