class ProfileDetailsResponse {
  final String status;
  final List<ProfileUser> data;

  ProfileDetailsResponse({required this.status, required this.data});

  factory ProfileDetailsResponse.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<ProfileUser> users = list.map((i) => ProfileUser.fromJson(i)).toList();

    return ProfileDetailsResponse(
      status: json['status'] ?? '',
      data: users,
    );
  }
}

class ProfileUser {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String password;
  final DateTime createdDate;

  ProfileUser({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.password,
    required this.createdDate,
  });

  factory ProfileUser.fromJson(Map<String, dynamic> json) {
    return ProfileUser(
      id: json['_id'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      mobile: json['mobile'] ?? '',
      password: json['password'] ?? '',
      createdDate: DateTime.tryParse(json['createdDate'] ?? '') ?? DateTime.now(),
    );
  }
}