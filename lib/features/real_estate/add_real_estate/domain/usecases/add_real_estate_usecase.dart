import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wejha/core/error/failures.dart';
import 'package:wejha/core/usecases/usecase.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_params.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/repositories/add_real_estate_repository.dart';

class AddRealEstate implements UseCase<void, AddRealEstateParams> {
  final AddRealEstateRepository repository;

  AddRealEstate(this.repository);

  @override
  Future<Either<Failure, void>> call(AddRealEstateParams params) async {
    return await repository.addRealEstate(params.params);
  }
}

class AddRealEstateParams extends Equatable {
  final RealEstateParams params;

  const AddRealEstateParams({required this.params});

  @override
  List<Object?> get props => [params];
}

