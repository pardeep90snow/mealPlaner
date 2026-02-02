import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_planer/controller/onboarding_controller.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    return Obx(() => Column(
      children: [
        LinearProgressIndicator(
          value: controller.currentStep.value / controller.totalSteps,
          minHeight: 6,
          borderRadius: BorderRadius.circular(10),
          backgroundColor: Colors.grey.shade200,
        ),
        const SizedBox(height: 8),
        Text("Step ${controller.currentStep.value} of ${controller.totalSteps}",
            style: Theme.of(context).textTheme.bodyMedium),
      ],
    ));
  }
}
