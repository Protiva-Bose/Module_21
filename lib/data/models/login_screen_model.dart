class LoginResponse {
  final bool status;
  final String message;
  final String? token;
  final User? user;

  LoginResponse({
    required this.status,
    required this.message,
    this.token,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    bool parsedStatus;
    if (json['status'] is bool) {
      parsedStatus = json['status'];
    } else if (json['status'] is String) {
      parsedStatus = json['status'].toLowerCase() == 'true';
    } else {
      parsedStatus = false;
    }

    return LoginResponse(
      status: parsedStatus,
      message: json['message'] ?? '',
      token: json['token'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class User {
  final int id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}