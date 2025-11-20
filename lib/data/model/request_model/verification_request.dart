class VerificationRequest {
  static Map<String, dynamic> verify(String email, String otp) {
    return {"email": email, "otp": otp};
  }

  static Map<String, dynamic> setPassword(String password) {
    return {"password": password};
  }

  static Map<String, dynamic> setEmail(String email) {
    return {"email": email};
  }
}
