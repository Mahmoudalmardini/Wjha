import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:wejha/core/constants/api_constants.dart';
import 'package:wejha/core/error/exceptions.dart';
import 'package:wejha/features/auth/register/data/models/register_request_model.dart';
import 'package:wejha/features/auth/register/data/models/register_response_model.dart';
import 'package:wejha/features/auth/register/data/models/verification_code_request_model.dart';
import 'package:wejha/features/auth/register/data/models/verification_request_model.dart';
import 'package:wejha/features/auth/register/data/models/verification_response_model.dart';

abstract class RegisterRemoteDataSource {
  Future<VerificationResponseModel> sendVerificationCode({
    required String fname,
    required String lname,
    required String email,
  });

  Future<VerificationResponseModel> verifyCode({
    required String email,
    required String code,
  });

  Future<RegisterResponseModel> completeRegistration({
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
    required String gender,
    required String birthday,
    required String fname,
    String? lname,
    String? roleId,
    String? photo,
  });
}

class RegisterRemoteDataSourceImpl implements RegisterRemoteDataSource {
  final Dio dio;

  RegisterRemoteDataSourceImpl({required this.dio});

  @override
  Future<VerificationResponseModel> sendVerificationCode({
    required String fname,
    required String lname,
    required String email,
  }) async {
    try {
      debugPrint('Sending verification code to email: $email');

      final requestModel = VerificationRequestModel(
        fname: fname,
        lname: lname,
        email: email,
      );

      // Print the request payload
      debugPrint('Request payload: ${jsonEncode(requestModel.toJson())}');

      final response = await dio.post(
        ApiConstants.sendVerificationCode,
        data: requestModel.toJson(),
      );

      debugPrint('Response received: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return VerificationResponseModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Server error occurred',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      debugPrint('DioException caught: ${e.message}');
      debugPrint('DioException type: ${e.type}');
      debugPrint('DioException response status: ${e.response?.statusCode}');
      debugPrint('DioException response data: ${e.response?.data}');

      // Handle connection errors first
      if (e.type == DioExceptionType.connectionTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
        );
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Server is taking too long to respond. Please try again later.',
        );
      } else if (e.type == DioExceptionType.connectionError) {
        throw ServerException(
          message: 'Cannot connect to the server. Please check your internet connection.',
        );
      }

      // Handle validation errors (422) and bad request errors (400) that might contain validation info
      if (e.response?.statusCode == 422 || e.response?.statusCode == 400) {
        final responseData = e.response?.data;
        final message = responseData?['message'] ?? 
                       (e.response?.statusCode == 400 ? 'Bad request' : 'Validation error');
        final errors = responseData?['errors'];
        
        // If there are validation errors, throw ValidationException
        if (errors != null) {
          throw ValidationException(
            message: message,
            errors: errors,
          );
        }
        
        // Otherwise, throw ServerException with the message from response
        throw ServerException(
          message: message,
          statusCode: e.response?.statusCode,
        );
      }
      
      // For any other error responses, extract message from response if available
      if (e.response?.data != null && e.response?.data['message'] != null) {
        throw ServerException(
          message: e.response?.data['message'],
          statusCode: e.response?.statusCode,
        );
      }
      
      throw ServerException(
        message: e.message ?? 'Server error occurred',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      debugPrint('General exception caught: $e');
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<VerificationResponseModel> verifyCode({
    required String email,
    required String code,
  }) async {
    try {
      debugPrint('Verifying code for email: $email');

      final requestModel = VerificationCodeRequestModel(
        email: email,
        code: code,
      );

      // Print the request payload
      debugPrint('Request payload: ${jsonEncode(requestModel.toJson())}');

      final response = await dio.post(
        ApiConstants.verifyCode,
        data: requestModel.toJson(),
      );

      debugPrint('Response received: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return VerificationResponseModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Server error occurred',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      debugPrint('DioException caught: ${e.message}');

      if (e.response?.statusCode == 422) {
        throw ValidationException(
          message: e.response?.data['message'] ?? 'Validation error',
          errors: e.response?.data['errors'],
        );
      }
      throw ServerException(
        message: e.message ?? 'Server error occurred',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      debugPrint('General exception caught: $e');
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<RegisterResponseModel> completeRegistration({
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
    required String gender,
    required String birthday,
    required String fname,
    String? lname,
    String? roleId,
    String? photo,
  }) async {
    try {
      debugPrint('Completing registration for email: $email');

      // Create form data for multipart request
      final formData = FormData.fromMap({
        'first_name': fname, // Backend expects 'first_name'
        if (lname != null && lname.isNotEmpty) 'last_name': lname, // Backend expects 'last_name'
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'phone': phone,
        'gender': gender,
        'birthday': birthday,
        if (roleId != null) 'role_id': roleId,
        if (photo != null) 'photo': await MultipartFile.fromFile(
          photo,
          filename: photo.split('/').last,
        ),
      });

      // Print the request payload (excluding file content for brevity)
      debugPrint('Request payload: ${formData.fields}');

      final response = await dio.post(
        ApiConstants.completeRegistration,
        data: formData,
      );

      debugPrint('Response received: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Check if response.data is null or not a Map
        if (response.data == null) {
          throw ServerException(
            message: 'Server returned empty response',
            statusCode: response.statusCode,
          );
        }
        
        // Backend returns: { status, data, statusCode, message }
        // We need to adapt it to Flutter's expected format
        final responseData = response.data;
        if (responseData is! Map<String, dynamic>) {
          throw ServerException(
            message: 'Invalid response format from server',
            statusCode: response.statusCode,
          );
        }
        
        // Transform backend response to Flutter's expected format
        // Backend: { status: "success", data: {id, first_name, last_name, email, role: {...}, avatar}, message: "..." }
        // Flutter expects: { message: "...", status: "...", data: { user: {id, fname, lname, email, role, photo} } }
        
        final backendUserData = responseData['data'];
        if (backendUserData == null || backendUserData is! Map<String, dynamic>) {
          throw ServerException(
            message: 'User data not found in response',
            statusCode: response.statusCode,
          );
        }
        
        // Map backend fields to Flutter's expected format
        final roleData = backendUserData['role'];
        String roleValue = '';
        if (roleData != null && roleData is Map<String, dynamic>) {
          // Backend returns role as object: { id, name, name_ar, name_en, ... }
          roleValue = roleData['id']?.toString() ?? roleData['name']?.toString() ?? '';
        } else {
          roleValue = backendUserData['role_id']?.toString() ?? '';
        }
        
        final transformedUser = {
          'id': backendUserData['id']?.toString() ?? '',
          'fname': backendUserData['first_name'] ?? backendUserData['fname'] ?? '',
          'lname': backendUserData['last_name'] ?? backendUserData['lname'] ?? '',
          'email': backendUserData['email'] ?? '',
          'role': roleValue,
          'photo': backendUserData['avatar'] ?? backendUserData['photo'],
        };
        
        final transformedData = {
          'message': responseData['message'] ?? 'Registration successful',
          'status': responseData['status'] ?? 'success',
          'data': {
            'user': transformedUser,
          },
        };
        
        return RegisterResponseModel.fromJson(transformedData);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Server error occurred',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      debugPrint('DioException caught: ${e.message}');
      debugPrint('DioException type: ${e.type}');
      debugPrint('DioException response: ${e.response?.data}');
      
      if (e.type == DioExceptionType.connectionTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check your internet connection.',
        );
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Server is taking too long to respond. Please try again later.',
        );
      } else if (e.type == DioExceptionType.connectionError) {
        throw ServerException(
          message: 'Cannot connect to the server. Please check your internet connection.',
        );
      }
      
      // Handle validation errors (422)
      if (e.response?.statusCode == 422) {
        final message = e.response?.data['message'] ?? 'Validation error';
        final errors = e.response?.data['errors'];
        throw ValidationException(
          message: message,
          errors: errors,
        );
      }
      
      // For any other error responses, extract message from response if available
      if (e.response?.data != null && e.response?.data['message'] != null) {
        throw ServerException(
          message: e.response?.data['message'],
          statusCode: e.response?.statusCode,
        );
      }
      
      throw ServerException(
        message: e.message ?? 'Server error occurred',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ValidationException) {
        rethrow; // Re-throw validation exceptions as is
      }
      
      debugPrint('General exception caught: $e');
      throw ServerException(message: e.toString());
    }
  }
}
