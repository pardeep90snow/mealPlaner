import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_planer/widgets/progress_header.dart';
import '../../../../routes/app_routes.dart';
import '../controller/onboarding_controller.dart';
import '../widgets/option_card.dart';

class GoalScreen extends StatelessWidget {
  const GoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Progress Header (dynamic step)
              const ProgressHeader(),

              const SizedBox(height: 30),

              Text(
                "What’s your main goal?",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              const Text("We’ll personalize your meals accordingly"),

              const SizedBox(height: 30),

              /// 🔹 Goal Options
              Obx(() => Column(
                children: [
                  OptionCard(
                    title: "Lose Weight",
                    selected:
                    controller.answers.value.goal == "Lose Weight",
                    onTap: () => controller.setGoal("Lose Weight"),
                  ),
                  OptionCard(
                    title: "Build Muscle",
                    selected:
                    controller.answers.value.goal == "Build Muscle",
                    onTap: () => controller.setGoal("Build Muscle"),
                  ),
                  OptionCard(
                    title: "Eat Healthier",
                    selected:
                    controller.answers.value.goal == "Eat Healthier",
                    onTap: () => controller.setGoal("Eat Healthier"),
                  ),
                ],
              )),

              const Spacer(),

              /// 🔹 Continue Button with validation + step + navigation
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (controller.answers.value.goal.isEmpty) {
                      Get.snackbar(
                        "Select a Goal",
                        "Please choose one option to continue",
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      return;
                    }

                    controller.nextStep(); // Move step to 2
                    Get.toNamed(AppRoutes.diet); // Navigate to Diet screen
                  },
                  child: const Text("Continue"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
