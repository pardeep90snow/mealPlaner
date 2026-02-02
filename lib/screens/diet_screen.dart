import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_planer/widgets/progress_header.dart';
import '../../../../routes/app_routes.dart';
import '../controller/onboarding_controller.dart';
import '../widgets/multi_select_chip.dart';

class DietScreen extends StatelessWidget {
  const DietScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    final options = [
      "Vegetarian",
      "Vegan",
      "Non-Vegetarian",
      "High Protein",
      "Low Carb",
      "Keto"
    ];

    return WillPopScope(
      onWillPop: () async {
        controller.previousStep();
        return true;
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔹 Progress Step
                const ProgressHeader(),
      
                const SizedBox(height: 30),
      
                Text(
                  "Select your diet",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                const Text("You can choose multiple options"),
      
                const SizedBox(height: 25),
      
                /// 🔹 Diet Options
                Obx(() => Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: options
                      .map(
                        (e) => MultiSelectChip(
                      label: e,
                      selected:
                      controller.answers.value.diets.contains(e),
                      onTap: () => controller.toggleDiet(e),
                    ),
                  )
                      .toList(),
                )),
      
                const Spacer(),
      
                /// 🔹 Continue Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (controller.answers.value.diets.isEmpty) {
                        Get.snackbar(
                          "Select Diet",
                          "Please select at least one diet preference",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        return;
                      }
      
                      controller.nextStep(); // Step 3
                      Get.toNamed(AppRoutes.allergy);
                    },
                    child: const Text("Continue"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
