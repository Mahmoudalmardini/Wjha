import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:wejha/core/constants/api_constants.dart';
import 'package:wejha/core/error/exceptions.dart';
import 'package:wejha/features/auth/login/data/models/login_request_model.dart';
import 'package:wejha/features/auth/login/data/models/login_response_model.dart';
import 'package:wejha/features/auth/login/data/models/refresh_token_request_model.dart';
import 'package:wejha/features/auth/login/data/models/refresh_token_response_model.dart';

abstract class LoginRemoteDataSource {
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  });
  
  Future<RefreshTokenResponseModel> refreshToken({
    required String refreshToken,
  });
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final Dio dio;

  LoginRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      debugPrint('Logging in with email: $email');
      
      final requestModel = LoginRequestModel(
        email: email,
        password: password,
      );

      // Print the request payload
      debugPrint('Request payload: ${jsonEncode(requestModel.toJson())}');

      final response = await dio.post(
        ApiConstants.login,
        data: requestModel.toJson(),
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
        // Backend: { status: "success", data: {...user data + token...}, message: "..." }
        // Flutter expects: { message: "...", status: "...", data: { user: {...}, access_token: "...", ... } }
        
        final backendData = responseData['data'];
        if (backendData == null || backendData is! Map<String, dynamic>) {
          throw ServerException(
            message: 'User data not found in response',
            statusCode: response.statusCode,
          );
        }
        
        // Extract token from backend data (token is in the data object)
        final token = backendData['token'] ?? '';
        final tokenType = backendData['token_type'] ?? 'Bearer';
        
        // Map backend fields to Flutter's expected format
        final roleData = backendData['role'];
        String roleValue = '';
        String roleIdValue = '';
        if (roleData != null && roleData is Map<String, dynamic>) {
          // Backend returns role as object: { id, name, name_ar, name_en, ... }
          roleIdValue = roleData['id']?.toString() ?? '';
          roleValue = roleData['name']?.toString() ?? roleData['name_en']?.toString() ?? '';
        } else {
          roleIdValue = backendData['role_id']?.toString() ?? '';
          roleValue = backendData['role_name']?.toString() ?? backendData['role']?.toString() ?? '';
        }
        
        final transformedUser = {
          'id': backendData['id']?.toString() ?? '',
          'fname': backendData['first_name'] ?? backendData['fname'] ?? '',
          'lname': backendData['last_name'] ?? backendData['lname'] ?? '',
          'email': backendData['email'] ?? '',
          'role': roleValue,
          'role_id': roleIdValue,
          'phone': backendData['phone'] ?? '',
          'gender': backendData['gender'] ?? '',
          'birthday': backendData['birthday'] ?? '',
          'auth_provider': backendData['auth_provider'] ?? 'email',
          'photo': backendData['avatar'] ?? backendData['photo'],
          'email_verified_at': backendData['email_verified_at'],
          'created_at': backendData['created_at']?.toString() ?? '',
          'updated_at': backendData['updated_at']?.toString() ?? '',
          'deleted_at': backendData['deleted_at']?.toString(),
        };
        
        final transformedData = {
          'message': responseData['message'] ?? 'Login successful',
          'status': responseData['status'] ?? 'success',
          'data': {
            'user': transformedUser,
            'access_token': token,
            'refresh_token': token, // Backend might not return refresh_token separately
            'token_type': tokenType,
            'expires_in': 900, // Default 15 minutes
          },
        };
        
        return LoginResponseModel.fromJson(transformedData);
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
      
      if (e.response?.statusCode == 422 || e.response?.statusCode == 401) {
        throw ValidationException(
          message: e.response?.data['message'] ?? 'Invalid credentials',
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
  Future<RefreshTokenResponseModel> refreshToken({
    required String refreshToken,
  }) async {
    try {
      debugPrint('Refreshing token');
      
      final requestModel = RefreshTokenRequestModel(
        refreshToken: refreshToken,
      );

      // Print the request payload
      debugPrint('Request payload: ${jsonEncode(requestModel.toJson())}');

      final response = await dio.post(
        ApiConstants.refreshToken,
        data: requestModel.toJson(),
      );

      debugPrint('Response received: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');

      if (response.statusCode == 200) {
        // Check if response.data is null or not a Map
        if (response.data == null) {
          throw ServerException(
            message: 'Server returned empty response',
            statusCode: response.statusCode,
          );
        }
        
        final responseData = response.data;
        if (responseData is! Map<String, dynamic>) {
          throw ServerException(
            message: 'Invalid response format from server',
            statusCode: response.statusCode,
          );
        }
        
        // Transform backend response to Flutter's expected format
        // Backend: { status: "success", data: {...token data...}, message: "..." }
        final backendData = responseData['data'];
        if (backendData == null || backendData is! Map<String, dynamic>) {
          throw ServerException(
            message: 'Token data not found in response',
            statusCode: response.statusCode,
          );
        }
        
        final transformedData = {
          'message': responseData['message'] ?? 'Token refreshed successfully',
          'status': responseData['status'] ?? 'success',
          'data': {
            'access_token': backendData['access_token'] ?? backendData['token'] ?? '',
            'refresh_token': backendData['refresh_token'] ?? backendData['token'] ?? '',
            'token_type': backendData['token_type'] ?? 'Bearer',
            'expires_in': backendData['expires_in'] ?? 900,
          },
        };
        
        return RefreshTokenResponseModel.fromJson(transformedData);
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
      
      if (e.response?.statusCode == 401) {
        throw AuthException(
          message: e.response?.data['message'] ?? 'Invalid or expired refresh token',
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
} 