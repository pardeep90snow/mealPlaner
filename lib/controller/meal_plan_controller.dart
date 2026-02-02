import 'package:get/get.dart';
import 'package:meal_planer/model/meal_model.dart';


class MealPlanController extends GetxController {
  var selectedDay = 0.obs;

  final mealPlans = [
    [
      Meal(
          title: "Breakfast",
          name: "Oats & Fruits",
          image:
          "https://images.unsplash.com/photo-1517673132405-a56a62b18caf"),
      Meal(
          title: "Lunch",
          name: "Chickpea Salad",
          image:
          "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
      Meal(
          title: "Dinner",
          name: "Grilled Paneer Bowl",
          image:
          "https://images.unsplash.com/photo-1604908176997-125f25cc6f3d"),
    ],
    [
      Meal(
          title: "Breakfast",
          name: "Avocado Toast",
          image:
          "https://images.unsplash.com/photo-1585238342024-78d387f4a707"),
      Meal(
          title: "Lunch",
          name: "Veggie Wrap",
          image:
          "https://images.unsplash.com/photo-1604908177522-040c6fbcf5c2"),
      Meal(
          title: "Dinner",
          name: "Quinoa Bowl",
          image:
          "https://images.unsplash.com/photo-1504674900247-0877df9cc836"),
    ],
  ];
}
