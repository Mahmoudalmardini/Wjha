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
      debugPrint('Base URL: ${dio.options.baseUrl}');
      debugPrint('Full URL: ${dio.options.baseUrl}/api/v1/realestates');

      // Always use FormData when images are present (matching Postman "Create Info Services" format)
      // When no images, use JSON (matching Postman "SellRealEstateAdd" format)
      if (model.images != null && model.images!.isNotEmpty) {
        // Use FormData for file uploads - matching Postman "Create Info Services" example
        final formDataMap = <String, dynamic>{
          'publisher': model.publisher,
          'offer_type': model.offerType,
          'main_address': model.mainAddress,
          'lat': model.lat.toString(), // FormData requires strings
          'lan': model.lan.toString(),
          'price': model.price.toString(),
          'payment_type': model.paymentType,
          if (model.rentType != null) 'rent_type': model.rentType,
          if (model.rateAllowedFor != null)
            'rate_allowed_for': model.rateAllowedFor,
          'city': model.city,
          'space': model.space.toString(),
          'brushes_status': model.brushesStatus,
          'facade': model.facade,
          'type': model.type,
          'number_of_rooms': model.numberOfRooms.toString(),
          'number_of_bathrooms': model.numberOfBathrooms.toString(),
          'floor': model.floor.toString(),
          'description': model.description,
        };

        // Add features if present - ensure it's sent as JSON array string or array
        if (model.features != null && model.features!.isNotEmpty) {
          formDataMap['features'] = model.features;
        }

        // Create FormData first, then add images manually
        final formData = FormData.fromMap(formDataMap);
        
        // Add images as images[] array (matching Postman "Create Info Services" format)
        for (var i = 0; i < model.images!.length; i++) {
          try {
            final file = await MultipartFile.fromFile(
              model.images![i],
              filename: 'image_$i.jpg',
            );
            // Add each file with images[] key to match Postman format
            formData.files.add(MapEntry('images[]', file));
          } catch (e) {
            debugPrint('Error loading image ${model.images![i]}: $e');
          }
        }
        
        debugPrint('Sending FormData with ${model.images!.length} images');
        debugPrint('FormData fields: ${formData.fields}');
        debugPrint('FormData files count: ${formData.files.length}');

        final response = await dio.post(
          '/api/v1/realestates',
          data: formData,
          options: Options(
            headers: {
              'Accept': 'application/json',
              // Don't set Content-Type manually - Dio will set it with boundary for FormData
            },
          ),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          debugPrint('Real estate added successfully: ${response.data}');
          return;
        } else {
          throw ServerException(
            message: response.data?['message'] ?? 'Failed to add real estate',
            statusCode: response.statusCode,
          );
        }
      } else {
        // Use JSON for text-only data (matching Postman "SellRealEstateAdd" format)
        final jsonData = model.toJson();
        debugPrint('Sending JSON data: $jsonData');

        final response = await dio.post(
          '/api/v1/realestates',
          data: jsonData,
          options: Options(
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          debugPrint('Real estate added successfully: ${response.data}');
          return;
        } else {
          throw ServerException(
            message: response.data?['message'] ?? 'Failed to add real estate',
            statusCode: response.statusCode,
          );
        }
      }
    } on DioException catch (e) {
      debugPrint('=== DIO EXCEPTION DETAILS ===');
      debugPrint('Message: ${e.message}');
      debugPrint('Type: ${e.type}');
      debugPrint('Status Code: ${e.response?.statusCode}');
      debugPrint('Response Data: ${e.response?.data}');
      debugPrint('Base URL: ${e.requestOptions.baseUrl}');
      debugPrint('Path: ${e.requestOptions.path}');
      debugPrint('Full URL: ${e.requestOptions.baseUrl}${e.requestOptions.path}');
      debugPrint('Method: ${e.requestOptions.method}');
      debugPrint('Headers: ${e.requestOptions.headers}');
      debugPrint('Has Auth Header: ${e.requestOptions.headers.containsKey('Authorization')}');
      if (e.requestOptions.headers.containsKey('Authorization')) {
        final authHeader = e.requestOptions.headers['Authorization'];
        debugPrint('Auth Header: ${authHeader?.toString().substring(0, authHeader.toString().length > 20 ? 20 : authHeader.toString().length)}...');
      }
      debugPrint('============================');

      // Handle 404 - Route not found
      if (e.response?.statusCode == 404) {
        final responseData = e.response?.data;
        String errorMessage = 'The API endpoint could not be found. Please check the server configuration.';
        
        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['message'] ?? 
              responseData['error'] ?? 
              'Route ${e.requestOptions.path} not found on server';
        } else if (responseData is String) {
          errorMessage = responseData;
        }
        
        throw ServerException(
          message: errorMessage,
          statusCode: 404,
        );
      }

      // Handle 422 - Validation error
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

      // Handle 401 - Unauthorized
      if (e.response?.statusCode == 401) {
        throw ServerException(
          message: 'Authentication failed. Please log in again.',
          statusCode: 401,
        );
      }

      // Handle other errors
      String errorMessage = 'Server error occurred';
      if (e.response?.data is Map<String, dynamic>) {
        errorMessage = e.response?.data['message'] ??
            e.response?.data['error'] ??
            e.message ??
            'Server error occurred';
      } else if (e.response?.data is String) {
        errorMessage = e.response?.data as String;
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

