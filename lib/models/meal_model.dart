class MealModel {
  MealModel({this.strMeal, this.strMealThumb, this.idMeal});

  String? strMeal;
  String? strMealThumb;
  String? idMeal;
  String? strArea;

  MealModel.fromJson(Map<String, dynamic> json) {
    strMeal = json['strMeal'];
    strMealThumb = json['strMealThumb'];
    idMeal = json['idMeal'];
    strArea = json['strArea'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['strMeal'] = strMeal;
    data['strMealThumb'] = strMealThumb;
    data['idMeal'] = idMeal;
    data['strArea'] = strArea;

    return data;
  }
}
