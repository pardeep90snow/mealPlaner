import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_planer/model/meal_model.dart';
import '../../../../routes/app_routes.dart';
import '../controller/meal_plan_controller.dart';

class MealPreviewScreen extends StatelessWidget {
  const MealPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MealPlanController());

    return Scaffold(
      appBar: AppBar(
          leading: SizedBox(),
          title: const Text("Your Meal Plan")),
      body: Column(
        children: [
          /// Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Here’s your personalized plan 🍽",
                  style: Theme.of(context).textTheme.headlineSmall),
            ),
          ),

          /// Day Tabs
          SizedBox(
            height: 45,
            child: Obx(() {
              final selectedIndex = controller.selectedDay.value; // ✅ read Rx first

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.mealPlans.length,
                itemBuilder: (_, index) {
                  final selected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () => controller.selectedDay.value = index,
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: selected
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Day ${index + 1}",
                        style: TextStyle(
                            color: selected ? Colors.white : Colors.black87),
                      ),
                    ),
                  );
                },
              );
            }),
          ),


          const SizedBox(height: 20),

          /// Meals Grid
          Expanded(
            child: Obx(() {
              final meals = controller.mealPlans[controller.selectedDay.value];

              return GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: meals.length + 1,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (_, index) {
                  if (index == meals.length) return const LockedMealCard();
                  return MealCard(meal: meals[index]);
                },
              );
            }),
          ),

          /// Bottom Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.subscription),
                child: const Text("Unlock Full Plan"),
              ),
            ),
          )
        ],
      ),
    );
  }
}



class MealCard extends StatelessWidget {
  final Meal meal;
  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.network(
              meal.image,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(meal.title,
                style:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(meal.name, style: const TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}



class LockedMealCard extends StatelessWidget {
  const LockedMealCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.grey.shade300,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: Container(
              alignment: Alignment.center,
              color: Colors.black.withOpacity(0.2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.lock, color: Colors.white, size: 28),
                  SizedBox(height: 8),
                  Text("Premium Meal",
                      style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
