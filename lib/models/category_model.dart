class CategoryModel {
  CategoryModel({this.strCategory});

  String? strCategory;

  CategoryModel.fromJson(Map<String, dynamic> json) {
    strCategory = json['strCategory'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['strCategory'] = strCategory;
    return data;
  }
}
