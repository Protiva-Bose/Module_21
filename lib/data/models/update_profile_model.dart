// lib/data/models/update_profile_model.dart
class UpdateProfileRequest {
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String password; // optional – only send if changed

  UpdateProfileRequest({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    this.password = '',
  });

  Map<String, dynamic> toJson() {
    final map = {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'mobile': mobile,
    };
    if (password.isNotEmpty) {
      map['password'] = password;
    }
    return map;
  }
}