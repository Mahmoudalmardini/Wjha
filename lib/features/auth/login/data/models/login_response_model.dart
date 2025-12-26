import '../../../../../core/utils/url_helper.dart';

class LoginResponseModel {
  final String message;
  final String status;
  final LoginResponseDataModel data;

  LoginResponseModel({
    required this.message,
    required this.status,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      message: json['message'] ?? '',
      status: json['status'] ?? 'success',
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? LoginResponseDataModel.fromJson(json['data'] as Map<String, dynamic>)
          : throw FormatException('Missing or invalid data field in response'),
    );
  }
}

class LoginResponseDataModel {
  final UserModel user;
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;

  LoginResponseDataModel({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
  });

  factory LoginResponseDataModel.fromJson(Map<String, dynamic> json) {
    if (json['user'] == null || json['user'] is! Map<String, dynamic>) {
      throw FormatException('Missing or invalid user field in response data');
    }
    return LoginResponseDataModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
      tokenType: json['token_type'] ?? 'bearer',
      expiresIn: json['expires_in'] is int ? json['expires_in'] : (json['expires_in'] != null ? int.tryParse(json['expires_in'].toString()) ?? 900 : 900),
    );
  }
}

class UserModel {
  final String id;
  final String fname;
  final String lname;
  final String role;
  final String roleId;
  final String email;
  final String emailVerifiedAt;
  final String phone;
  final String gender;
  final String birthday;
  final String authProvider;
  final String? photo;
  final String? refreshTokenExpiresAt;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;

  UserModel({
    required this.id,
    required this.fname,
    required this.lname,
    required this.role,
    required this.roleId,
    required this.email,
    required this.emailVerifiedAt,
    required this.phone,
    required this.gender,
    required this.birthday,
    required this.authProvider,
    this.photo,
    this.refreshTokenExpiresAt,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? '').toString(),
      fname: json['fname'] ?? '',
      lname: json['lname'] ?? '',
      role: json['role_name'] ?? json['role'] ?? 'user',
      roleId: (json['role_id'] ?? '').toString(),
      email: json['email'] ?? '',
      emailVerifiedAt: json['email_verified_at']?.toString() ?? '',
      phone: json['phone'] ?? '',
      gender: json['gender'] ?? '',
      birthday: json['birthday'] ?? '',
      authProvider: json['auth_provider'] ?? 'email',
      photo: json['photo'] != null ? UrlHelper.formatImageUrl(json['photo']) : null,
      refreshTokenExpiresAt: json['refresh_token_expires_at']?.toString(),
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      deletedAt: json['deleted_at']?.toString(),
    );
  }
} 