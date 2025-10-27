class UserModel {
  final String? token;
  final String? message;
  final bool? success;

  UserModel({this.token, this.message, this.success});

  // Factory for Signin API
  factory UserModel.fromSignin(Map<String, dynamic> json) {
    return UserModel(
      token: json['token']?.toString(),
      message: json['message']?.toString(),
      success: json['status'] == true, // often APIs send "status": true/false
    );
  }

  // Factory for Generic responses (like signup)
  factory UserModel.fromGeneric(Map<String, dynamic> json) {
    return UserModel(
      message: json['message']?.toString(),
      success: json['status'] == true,
    );
  }

  @override
  String toString() =>
      'UserModel(success: $success, message: $message, token: $token)';
}
