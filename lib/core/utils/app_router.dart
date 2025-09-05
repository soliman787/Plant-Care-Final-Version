import 'package:go_router/go_router.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/sign_in_view.dart';
import 'package:plant_care_pre_release/features/chatbot/presentation/views/chat_view.dart';
import 'package:plant_care_pre_release/features/chatbot/presentation/views/chatbot_view.dart';
import 'package:plant_care_pre_release/features/home/presentation/views/home_view.dart';
import 'package:plant_care_pre_release/features/on_boarding/presentation/views/initial_select_language_view.dart';
import 'package:plant_care_pre_release/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:plant_care_pre_release/features/pests_and_diseases/presentation/views/pets_and_disease_view.dart';
import 'package:plant_care_pre_release/features/profile/presentation/views/profile_view.dart';

import '../../features/auth/presentation/views/sign_up_view.dart';
import '../local/cache_helper.dart';

abstract class AppRouter{
  static const kOnBoardingView = '/onBoardingView';
  static const kInitialSelectLanguageView = '/initialSelectLanguageView';
  static const kSignInView = '/loginView';
  static const kSignupView = '/signupView';
  static const kHomeView = '/homeView';
  static const kProfileView = '/profileView';
  static const kChatView = '/chatView';
  static const kChatbotView = '/chatbotView';
  static const kPetsAndDiseaseView = '/petsAndDiseaseView';
  static const kResultsView = '/resultsView';
  static final router = GoRouter(
    routes:[

      GoRoute(
        path: '/',
        builder: (context, state) {
          final bool isFirstTime = CacheHelper.getBool(key: CacheHelper.isOnBoard) ?? true;
          return isFirstTime ? const InitialSelectLanguageView() : const SignInView();
        },
      ),

      GoRoute(
        path: kSignupView,
        builder: (context, state) => const SignUpView(),
      ),
      GoRoute(
        path: kOnBoardingView,
        builder: (context, state) => const OnBoardingView(),
      ),
      GoRoute(
        path: kSignInView,
        builder: (context, state) => const SignInView(),
      ),
      GoRoute(
        path: kHomeView,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: kProfileView,
        builder: (context, state) => const ProfileView(),
      ),
      GoRoute(
        path: kChatView,
        builder: (context, state) => const ChatView(),
      ),
      GoRoute(
        path: kChatbotView,
        builder: (context, state) => const ChatbotView(),
      ),
      GoRoute(
        path: kPetsAndDiseaseView,
        builder: (context, state) => const PetsAndDiseaseView(),
      ),
  
    ]
  );
}