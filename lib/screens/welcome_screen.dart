import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_planer/routes/app_routes.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            const Spacer(),

            Icon(Icons.restaurant_menu,
                size: 90, color: Theme.of(context).colorScheme.primary),

            const SizedBox(height: 30),

            Text("Smart Meal Plans Made for You",
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center),

            const SizedBox(height: 12),

            const Text(
              "AI-generated meals based on your goals, diet, and cooking style.",
              textAlign: TextAlign.center,
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.goal),
                child: const Text("Get Started"),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
