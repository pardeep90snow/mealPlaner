import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_planer/widgets/progress_header.dart';
import '../../../../routes/app_routes.dart';
import '../controller/onboarding_controller.dart';
import '../widgets/option_card.dart';

class CookingTimeScreen extends StatelessWidget {
  const CookingTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    return Scaffold(
      appBar: AppBar(title: const Text("Cooking Style")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProgressHeader(),
            const SizedBox(height: 20),

            /// ⏱ Cooking Time
            Text("How much time can you cook?",
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),

            Obx(() => Column(
              children: [
                OptionCard(
                  title: "15 Minutes",
                  selected: controller.answers.value.cookingTime == "15 Minutes",
                  onTap: () => controller.setCookingTime("15 Minutes"),
                ),
                OptionCard(
                  title: "30 Minutes",
                  selected: controller.answers.value.cookingTime == "30 Minutes",
                  onTap: () => controller.setCookingTime("30 Minutes"),
                ),
                OptionCard(
                  title: "45+ Minutes",
                  selected: controller.answers.value.cookingTime == "45+ Minutes",
                  onTap: () => controller.setCookingTime("45+ Minutes"),
                ),
              ],
            )),

            const SizedBox(height: 30),

            /// 👨‍🍳 Cooking Skill
            Text("Your cooking level",
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),

            Obx(() => Column(
              children: [
                OptionCard(
                  title: "Beginner",
                  selected: controller.answers.value.cookingLevel == "Beginner",
                  onTap: () => controller.setCookingLevel("Beginner"),
                ),
                OptionCard(
                  title: "Comfortable",
                  selected: controller.answers.value.cookingLevel == "Comfortable",
                  onTap: () => controller.setCookingLevel("Comfortable"),
                ),
                OptionCard(
                  title: "Love Cooking",
                  selected: controller.answers.value.cookingLevel == "Love Cooking",
                  onTap: () => controller.setCookingLevel("Love Cooking"),
                ),
              ],
            )),

            const Spacer(),

            /// ✅ Continue Button (NOW PROPERLY PLACED)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (controller.answers.value.cookingTime.isEmpty ||
                      controller.answers.value.cookingLevel.isEmpty) {
                    Get.snackbar(
                      "Complete Selection",
                      "Please select time and skill level",
                      snackPosition: SnackPosition.BOTTOM,
                    );
                    return;
                  }

                  controller.nextStep();
                  Get.toNamed(AppRoutes.planSummary);
                },
                child: const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
