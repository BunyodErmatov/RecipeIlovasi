class IngredientModel {
  IngredientModel({
    this.idIngredient,
    this.strIngredient,
    this.strDescription,
    this.strThumb,
    this.strType,
  });

  String? idIngredient;
  String? strIngredient;
  String? strDescription;
  String? strThumb;
  String? strType;

  IngredientModel.fromJson(Map<String, dynamic> json) {
    idIngredient = json['idIngredient'];
    strIngredient = json['strIngredient'];
    strDescription = json['strDescription'];
    strThumb = json['strThumb'];
    strType = json['strType'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['idIngredient'] = idIngredient;
    data['strIngredient'] = strIngredient;
    data['strDescription'] = strDescription;
    data['strThumb'] = strThumb;
    data['strType'] = strType;
    return data;
  }
}
