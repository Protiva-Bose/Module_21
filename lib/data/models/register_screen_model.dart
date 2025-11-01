class RegisterResponse {
  final String status;
  final RegisterData data;

  RegisterResponse({required this.status, required this.data});

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      status: json['status'],
      data: RegisterData.fromJson(json['data']),
    );
  }
}

class RegisterData {
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String password;
  final String createdDate;
  final String id;

  RegisterData({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.password,
    required this.createdDate,
    required this.id,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) {
    return RegisterData(
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      mobile: json['mobile'],
      password: json['password'],
      createdDate: json['createdDate'],
      id: json['_id'],
    );
  }
}
