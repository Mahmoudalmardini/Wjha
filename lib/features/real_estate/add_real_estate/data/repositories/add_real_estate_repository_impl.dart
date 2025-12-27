import 'package:dartz/dartz.dart';
import 'package:wejha/core/error/exceptions.dart';
import 'package:wejha/core/error/failures.dart';
import 'package:wejha/core/network/network_info.dart';
import 'package:wejha/features/real_estate/add_real_estate/data/datasources/add_real_estate_remote_datasource.dart';
import 'package:wejha/features/real_estate/add_real_estate/data/models/real_estate_model.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_params.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/repositories/add_real_estate_repository.dart';

class AddRealEstateRepositoryImpl implements AddRealEstateRepository {
  final AddRealEstateRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  AddRealEstateRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, void>> addRealEstate(RealEstateParams params) async {
    if (await networkInfo.isConnected) {
      try {
        final model = RealEstateModel(
          publisher: params.publisher,
          offerType: params.offerType,
          mainAddress: params.mainAddress,
          lat: params.lat,
          lan: params.lan,
          price: params.price,
          paymentType: params.paymentType,
          rentType: params.rentType,
          rateAllowedFor: params.rateAllowedFor,
          city: params.city,
          space: params.space,
          brushesStatus: params.brushesStatus,
          facade: params.facade,
          type: params.type,
          numberOfRooms: params.numberOfRooms,
          numberOfBathrooms: params.numberOfBathrooms,
          floor: params.floor,
          description: params.description,
          features: params.features,
          images: params.images,
        );

        await remoteDataSource.addRealEstate(model);
        return const Right(null);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on ValidationException catch (e) {
        return Left(ValidationFailure(message: e.message, errors: e.errors));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }
  }
}

