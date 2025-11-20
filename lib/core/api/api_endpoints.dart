// lib/core/api/api_endpoints.dart

class ApiEndpoints {
  ApiEndpoints._();

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';

  // User
  static const String userProfile = '/user/profile';
  static const String updateProfile = '/user/update';

  // Products (Example)
  static const String getAllProducts = '/products';
  static const String getProductById = '/products/{id}';

// Replace placeholders dynamically like:
// ApiEndpoints.getProductById.replaceAll('{id}', '123')
}

