import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_planer/widgets/progress_header.dart';
import '../../../../routes/app_routes.dart';
import '../controller/onboarding_controller.dart';
import '../widgets/multi_select_chip.dart';

class AllergyScreen extends StatelessWidget {
  const AllergyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    final allergies = ["Nuts", "Dairy", "Gluten", "Eggs", "Seafood"];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Dynamic Step Header (This should now show Step 3 of 5)
              const ProgressHeader(),

              const SizedBox(height: 30),

              Text(
                "Do you have any allergies?",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              const Text("Select any that apply to you"),

              const SizedBox(height: 25),

              /// 🔹 Allergy Options
              Obx(() => Wrap(
                spacing: 12,
                runSpacing: 12,
                children: allergies
                    .map(
                      (e) => MultiSelectChip(
                    label: e,
                    selected:
                    controller.answers.value.allergies.contains(e),
                    onTap: () => controller.toggleAllergy(e),
                  ),
                )
                    .toList(),
              )),

              const Spacer(),

              /// 🔹 Continue Button → Go to Cooking Screen
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Allergies are optional → no validation needed

                    controller.nextStep(); // Step 4
                    Get.toNamed(AppRoutes.cookingTime);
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
