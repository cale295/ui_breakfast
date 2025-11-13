import 'package:flutter/material.dart';

class CategoryModel {
  String name;
  String iconPath;
  Color boxColor;

  CategoryModel({required this.name, required this.iconPath, required this.boxColor});

  static List<CategoryModel> getCategories() {
    List<CategoryModel> categories = [];

    categories.add(
      CategoryModel(name: 'Salad', iconPath: 'assets/icons/plate.svg', boxColor: Color(0xffEAEEFF)),
    );
    categories.add(
      CategoryModel(name: 'pie', iconPath: 'assets/icons/pie.svg', boxColor: Color(0xffF4E8FC)),
    );
    categories.add(
      CategoryModel(
        name: 'cake',
        iconPath: 'assets/icons/pancakes.svg',
        boxColor: Color(0xffF5E9FB),
      ),
    );
    categories.add(
      CategoryModel(
        name: 'Smoothies',
        iconPath: 'assets/icons/orange-snacks.svg',
        boxColor: Color(0xffF9EBF8),
      ),
    );
    categories.add(
      CategoryModel(name: 'Salad', iconPath: 'assets/icons/plate.svg', boxColor: Color(0xffEAEEFF)),
    );
    categories.add(
      CategoryModel(name: 'pie', iconPath: 'assets/icons/pie.svg', boxColor: Color(0xffF4E8FC)),
    );
    return categories;
  }
}
