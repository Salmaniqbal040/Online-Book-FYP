class SubCategoryModel {
  static const tableName = 'subcategories';

  String? id;
  String? name;
  String? categoryId;

  SubCategoryModel();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['categoryId'] = categoryId;
    return data;
  }

  SubCategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    categoryId = json['categoryId'];
  }
}
