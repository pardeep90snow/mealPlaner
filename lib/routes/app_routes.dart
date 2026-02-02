import 'package:get/get.dart';
import 'package:meal_planer/bindings/onboard_bindings.dart';
import 'package:meal_planer/screens/ai_loading_screen.dart';
import 'package:meal_planer/screens/allergy_screen.dart';
import 'package:meal_planer/screens/cooking_time_screen.dart';
import 'package:meal_planer/screens/diet_screen.dart';
import 'package:meal_planer/screens/goal_screen.dart';
import 'package:meal_planer/screens/meal_preview_screen.dart';
import 'package:meal_planer/screens/plan_summary_screen.dart';
import 'package:meal_planer/screens/subscription_screen.dart';
import 'package:meal_planer/screens/welcome_screen.dart';


class AppRoutes {
  static const welcome = '/welcome';
  static const goal = '/goal';
  static const diet = '/diet';
  static const allergy = '/allergy';
  static const cookingTime = '/cooking-time';
  static const aiLoading = '/ai-loading';
  static const mealPreview = '/meal-preview';
  static const subscription = '/subscription';
  static const planSummary = '/plan-summary';

  static final pages = [

    GetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomeScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.goal,
      page: () => const GoalScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.diet,
      page: () => const DietScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.allergy,
      page: () => const AllergyScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.cookingTime,
      page: () => const CookingTimeScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.aiLoading,
      page: () => const AiLoadingScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.mealPreview,
      page: () => const MealPreviewScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.subscription,
      page: () => const SubscriptionScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.planSummary,
      page: () => const PlanSummaryScreen(),
      binding: OnboardingBinding(),
    ),

  ];

}
