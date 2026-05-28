  import 'package:flutter/material.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/questionnaire/screens/questionnaire_list_screen.dart';
import 'features/questionnaire/screens/questionnaire_detail_screen.dart';
import 'features/responses/screens/responses_history_screen.dart';
import 'features/responses/screens/response_detail_screen.dart';
import 'features/recommendations/screens/recommendations_screen.dart';
import 'features/profile/screens/profile_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/questionnaires':
        return MaterialPageRoute(
          builder: (_) => const QuestionnaireListScreen(),
        );
      case '/questionnaire-detail':
        final questionnaireId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) =>
              QuestionnaireDetailScreen(questionnaireId: questionnaireId),
        );
      case '/responses':
        return MaterialPageRoute(
          builder: (_) => const ResponsesHistoryScreen(),
        );
      case '/response-detail':
        final responseId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => ResponseDetailScreen(responseId: responseId),
        );
      case '/recommendations':
        int? responseId;
        String? riskLevel;
        final args = settings.arguments;
        if (args is int) {
          responseId = args;
        } else if (args is String) {
          riskLevel = args;
        } else if (args is Map) {
          final dynamic responseArg = args['responseId'];
          final dynamic riskArg = args['riskLevel'];
          if (responseArg is int) responseId = responseArg;
          if (riskArg is String) riskLevel = riskArg;
        }
        return MaterialPageRoute(
          builder: (_) => RecommendationsScreen(
            responseId: responseId,
            riskLevel: riskLevel,
          ),
        );
      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Halaman ${settings.name} tidak ditemukan'),
            ),
          ),
        );
    }
  }
}
