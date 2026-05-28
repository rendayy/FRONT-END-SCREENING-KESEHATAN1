class ApiConstants {
  // Base URL - sesuaikan dengan backend Anda
  static const String baseUrl =
      'http://127.0.0.1:5000/api'; // atau IP address server Anda

  // Auth endpoints
  static const String register = '/auth/register/';
  static const String login = '/auth/login/';
  static const String logout = '/auth/logout/';
  static const String me = '/auth/me/';

  // Health endpoint
  static const String health = '/health/';

  // Questionnaires endpoints
  static const String questionnaires = '/questionnaires/';
  static String questionnaireDetail(int id) => '/questionnaires/$id/';

  // Responses endpoints
  static const String responses = '/responses/';
  static String responseDetail(int id) => '/responses/$id/';

  // Recommendations endpoints
  static const String recommendations = '/recommendations/';
  static String recommendationsByResponse(int responseId) =>
      '/recommendations/response/$responseId/';
  static const String overpassRecommendations = '/recommendations/overpass/';

  // Locations endpoints
  static const String locations = '/locations/';
  static String userLocations(int userId) => '/locations/user/$userId/';

  // Services endpoints
  static const String providers = '/services/providers/';
  static String providerDetail(int providerId) =>
      '/services/providers/$providerId/';
  static String providerServices(int providerId) =>
      '/services/providers/$providerId/services/';

  static const String serviceTypes = '/services/types/';
  static String serviceTypeDetail(int typeId) => '/services/types/$typeId/';

  // Users endpoints
  static const String users = '/users/';
  static String userDetail(int userId) => '/users/$userId/';
}
