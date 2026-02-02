import 'package:get/get.dart';
import 'package:meal_planer/model/onboarding_answers_model.dart';


class OnboardingController extends GetxController {
  var answers = OnboardingAnswers().obs;

  var currentStep = 1.obs;
  final totalSteps = 5;

  void nextStep() {
    if (currentStep.value < totalSteps) {
      currentStep.value++;
    }
  }

  void previousStep() {
    if (currentStep.value > 1) {
      currentStep.value--;
    }
  }

  void setGoal(String goal) => answers.update((val) => val!.goal = goal);

  void toggleDiet(String diet) {
    answers.update((val) {
      val!.diets.contains(diet) ? val.diets.remove(diet) : val.diets.add(diet);
    });
  }

  void toggleAllergy(String item) {
    answers.update((val) {
      val!.allergies.contains(item)
          ? val.allergies.remove(item)
          : val.allergies.add(item);
    });
  }

  void setCookingTime(String time) =>
      answers.update((val) => val!.cookingTime = time);

  void setCookingLevel(String level) =>
      answers.update((val) => val!.cookingLevel = level);
}
