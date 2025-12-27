import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:wejha/core/constants/api_constants.dart';
import 'package:wejha/core/error/exceptions.dart';
import 'package:wejha/features/real_estate/add_real_estate/data/models/real_estate_model.dart';

abstract class AddRealEstateRemoteDataSource {
  Future<void> addRealEstate(RealEstateModel model);
}

class AddRealEstateRemoteDataSourceImpl
    implements AddRealEstateRemoteDataSource {
  final Dio dio;

  AddRealEstateRemoteDataSourceImpl({required this.dio});

  @override
  Future<void> addRealEstate(RealEstateModel model) async {
    try {
      debugPrint('Adding real estate: ${model.toJson()}');

      // Check if we have images to upload
      if (model.images != null && model.images!.isNotEmpty) {
        // Use FormData for file uploads
        final formData = FormData.fromMap({
          'publisher': model.publisher,
          'offer_type': model.offerType,
          'main_address': model.mainAddress,
          'lat': model.lat,
          'lan': model.lan,
          'price': model.price,
          'payment_type': model.paymentType,
          if (model.rentType != null) 'rent_type': model.rentType,
          if (model.rateAllowedFor != null)
            'rate_allowed_for': model.rateAllowedFor,
          'city': model.city,
          'space': model.space,
          'brushes_status': model.brushesStatus,
          'facade': model.facade,
          'type': model.type,
          'number_of_rooms': model.numberOfRooms,
          'number_of_bathrooms': model.numberOfBathrooms,
          'floor': model.floor,
          'description': model.description,
          'features': model.features,
          // Add images
          for (var i = 0; i < model.images!.length; i++)
            'images[$i]': await MultipartFile.fromFile(
              model.images![i],
              filename: 'image_$i.jpg',
            ),
        });

        final response = await dio.post(
          '/api/v1/realestates',
          data: formData,
          options: Options(
            headers: {
              'Content-Type': 'multipart/form-data',
              'Accept': 'application/json',
            },
          ),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          debugPrint('Real estate added successfully');
          return;
        } else {
          throw ServerException(
            message: response.data?['message'] ?? 'Failed to add real estate',
            statusCode: response.statusCode,
          );
        }
      } else {
        // Use JSON for text-only data
        final response = await dio.post(
          '/api/v1/realestates',
          data: model.toJson(),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          debugPrint('Real estate added successfully');
          return;
        } else {
          throw ServerException(
            message: response.data?['message'] ?? 'Failed to add real estate',
            statusCode: response.statusCode,
          );
        }
      }
    } on DioException catch (e) {
      debugPrint('DioException caught: ${e.message}');
      debugPrint('DioException type: ${e.type}');
      debugPrint('DioException response: ${e.response?.data}');

      if (e.response?.statusCode == 422) {
        final responseData = e.response?.data;
        String errorMessage = 'Validation error';
        Map<String, dynamic>? errorDetails;

        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['message'] ??
              responseData['error'] ??
              responseData['errors']?.toString() ??
              'Validation error';
          errorDetails = responseData['errors'];
        }

        throw ValidationException(
          message: errorMessage,
          errors: errorDetails,
        );
      }

      String errorMessage = 'Server error occurred';
      if (e.response?.data is Map<String, dynamic>) {
        errorMessage = e.response?.data['message'] ??
            e.response?.data['error'] ??
            e.message ??
            'Server error occurred';
      } else if (e.message != null) {
        errorMessage = e.message!;
      }

      throw ServerException(
        message: errorMessage,
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      debugPrint('General exception caught: $e');
      throw ServerException(message: e.toString());
    }
  }
}

