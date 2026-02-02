class OnboardingAnswers {
  String goal;
  List<String> diets;
  List<String> allergies;
  String cookingTime;
  String cookingLevel;

  OnboardingAnswers({
    this.goal = '',
    List<String>? diets,
    List<String>? allergies,
    this.cookingTime = '',
    this.cookingLevel = '',
  })  : diets = diets ?? [],
        allergies = allergies ?? [];
}
