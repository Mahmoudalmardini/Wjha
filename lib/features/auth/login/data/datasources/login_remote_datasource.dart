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
      debugPrint('Response data type: ${response.data.runtimeType}');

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
          debugPrint('Response is not a Map. Type: ${responseData.runtimeType}');
          throw ServerException(
            message: 'Invalid response format from server. Expected JSON object.',
            statusCode: response.statusCode,
          );
        }
        
        debugPrint('Response keys: ${responseData.keys}');
        
        // Transform backend response to Flutter's expected format
        // Backend: { status: "success", data: {...user data + token...}, message: "..." }
        // Flutter expects: { message: "...", status: "...", data: { user: {...}, access_token: "...", ... } }
        
        final backendData = responseData['data'];
        if (backendData == null) {
          debugPrint('No data field in response. Available keys: ${responseData.keys}');
          throw ServerException(
            message: 'User data not found in response. Response structure: ${responseData.keys}',
            statusCode: response.statusCode,
          );
        }
        
        if (backendData is! Map<String, dynamic>) {
          debugPrint('Data field is not a Map. Type: ${backendData.runtimeType}');
          throw ServerException(
            message: 'User data is not in expected format',
            statusCode: response.statusCode,
          );
        }
        
        debugPrint('Backend data keys: ${backendData.keys}');
        
        // Extract token from backend data
        // Backend UserResource returns token directly in the data object
        // Try multiple possible token field names
        final token = backendData['token'] ?? 
                     backendData['access_token'] ?? 
                     backendData['auth_token'] ?? 
                     '';
        
        // Validate token is not empty
        if (token.isEmpty) {
          debugPrint('Warning: Token is empty in response. Available keys: ${backendData.keys}');
          debugPrint('Full backend data: $backendData');
          throw ServerException(
            message: 'Authentication token not found in response. Available keys: ${backendData.keys}',
            statusCode: response.statusCode,
          );
        }
        
        // Backend doesn't return token_type in UserResource, default to Bearer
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
        
        // Backend UserResource returns: id, first_name, last_name, email, phone, avatar, role (object), token
        final transformedUser = {
          'id': backendData['id']?.toString() ?? '',
          'fname': backendData['first_name'] ?? backendData['fname'] ?? '',
          'lname': backendData['last_name'] ?? backendData['lname'] ?? '',
          'email': backendData['email'] ?? '',
          'role': roleValue,
          'role_id': roleIdValue,
          'phone': backendData['phone'] ?? '',
          'gender': backendData['gender'] ?? '',
          'birthday': backendData['birthday']?.toString() ?? '',
          'auth_provider': backendData['auth_provider'] ?? 'email',
          'photo': backendData['avatar'] ?? backendData['photo'],
          'email_verified_at': backendData['email_verified_at']?.toString() ?? backendData['confirmed_at']?.toString() ?? '',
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
        
        try {
          return LoginResponseModel.fromJson(transformedData);
        } on FormatException catch (e) {
          debugPrint('FormatException while parsing login response: $e');
          debugPrint('Transformed data: $transformedData');
          throw ServerException(
            message: 'Invalid response format: ${e.message}',
            statusCode: response.statusCode,
          );
        }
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
      debugPrint('Request URL: ${e.requestOptions.uri}');
      debugPrint('Base URL: ${e.requestOptions.baseUrl}');
      
      if (e.type == DioExceptionType.connectionTimeout) {
        throw ServerException(
          message: 'Connection timeout. Please check that the backend server is running at ${e.requestOptions.baseUrl}',
        );
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw ServerException(
          message: 'Server is taking too long to respond. Please try again later.',
        );
      } else if (e.type == DioExceptionType.connectionError) {
        final baseUrl = e.requestOptions.baseUrl;
        throw ServerException(
          message: 'Cannot connect to the server at $baseUrl. Please check:\n'
              '1. The backend server is running (docker-compose up)\n'
              '2. The IP address in lib/core/config/environment.dart matches your computer\'s IP\n'
              '3. Your device/emulator is on the same network as the backend server\n'
              '4. For Android Emulator: Use http://10.0.2.2:8000\n'
              '5. For iOS Simulator: Use http://localhost:8000',
        );
      }
      
      final statusCode = e.response?.statusCode;
      final responseData = e.response?.data;
      
      if (statusCode == 422 || statusCode == 401) {
        String errorMessage = 'Invalid credentials';
        Map<String, dynamic>? errorDetails;
        
        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['message'] ?? 
                         responseData['error'] ?? 
                         responseData['errors']?.toString() ?? 
                         'Invalid credentials';
          errorDetails = responseData['errors'];
        } else if (responseData is String) {
          errorMessage = responseData;
        }
        
        throw ValidationException(
          message: errorMessage,
          errors: errorDetails,
        );
      }
      
      // Extract error message from response
      String errorMessage = 'Server error occurred';
      if (responseData is Map<String, dynamic>) {
        errorMessage = responseData['message'] ?? 
                       responseData['error'] ?? 
                       e.message ?? 
                       'Server error occurred';
      } else if (responseData is String) {
        errorMessage = responseData;
      } else if (e.message != null) {
        errorMessage = e.message!;
      }
      
      throw ServerException(
        message: errorMessage,
        statusCode: statusCode,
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