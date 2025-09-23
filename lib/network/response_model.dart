class ResponseModel {
  bool success;
  String message;
  String? token;
  String? otp;
  UserModel? user;

  ResponseModel({
    required this.success,
    required this.message,
    this.token,
    this.user,
    this.otp,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'], // Null ho sakta hai
      otp: json['otp'], // Null ho sakta hai
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }
}

class UserModel {
  final String? id;
  final String? email;
  final String? userType;

  UserModel({this.id, this.email, this.userType});

  // JSON se object banane ke liye
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String?,
      email: json['email'] as String?,
      userType: json['userType'] as String?,
    );
  }

  // Object ko JSON me convert karne ke liye
  Map<String, dynamic> toJson() {
    return {'id': id, 'email': email, 'userType': userType};
  }

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, userType: $userType)';
  }
}
