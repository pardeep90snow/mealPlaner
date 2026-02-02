import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/onboarding_controller.dart';
import '../../../../routes/app_routes.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/onboarding_controller.dart';
import '../../../../routes/app_routes.dart';

class PlanSummaryScreen extends StatelessWidget {
  const PlanSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    return Scaffold(
      appBar: AppBar(title: const Text("Your Plan Setup")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Obx(() {
            final data = controller.answers.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("We’ll create your plan based on:",
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 24),

                _tile("Goal", data.goal.isEmpty ? "-" : data.goal),
                _tile("Diet", data.diets.isEmpty ? "-" : data.diets.join(", ")),
                _tile("Allergies",
                    data.allergies.isEmpty ? "None" : data.allergies.join(", ")),
                _tile("Cooking Time",
                    data.cookingTime.isEmpty ? "-" : data.cookingTime),
                _tile("Cooking Level",
                    data.cookingLevel.isEmpty ? "-" : data.cookingLevel),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.nextStep();
                      Get.toNamed(AppRoutes.aiLoading);
                    },
                    child: const Text("Generate My Meal Plan"),
                  ),
                )
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _tile(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          Flexible(child: Text(value, textAlign: TextAlign.end)),
        ],
      ),
    );
  }
}

class SummaryTile extends StatelessWidget {
  final String title;
  final String value;

  const SummaryTile({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          Flexible(child: Text(value, textAlign: TextAlign.end)),
        ],
      ),
    );
  }
}
