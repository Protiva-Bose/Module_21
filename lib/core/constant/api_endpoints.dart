class ApiEndPoints {
  ApiEndPoints._();
  static const String baseUrl = 'http://35.73.30.144:2005/api/v1';

  static const String login = '$baseUrl/Login';
  static const String verifyMail = '$baseUrl/RecoverVerifyEmail';
  static const String verifyOtp = '$baseUrl/RecoverVerifyOtp';
  static const String changePassword = '$baseUrl/RecoverResetPassword';
  static const String register = '$baseUrl/Registration';
  static const String profileDetails = '$baseUrl/ProfileDetails';
  static const String updateProfile = '$baseUrl/ProfileUpdate';
  static const String createTask = '$baseUrl/createTask';
  static  String getTask(String status) => '$baseUrl/listTaskByStatus/$status';

  static const String deleteTask = '$baseUrl/deleteTask';
  static const String updatedpTask = '$baseUrl/updateTaskStatus';

}