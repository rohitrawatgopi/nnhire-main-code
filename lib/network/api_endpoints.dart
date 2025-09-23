class ApiEndpoints {
  // Base URL for NN Hire
  static const String baseUrl = "https://api.nnhire.novanectar.in/";

  // Auth
  static const String login = "api/auth/login"; // POST
  static const String signUp = "api/auth/signup"; // PUT

  // OTP
  static const String sendOtp = "api/send-otp"; // POST
  static const String verifyOtp = "api/verify-otp"; // POST
}
