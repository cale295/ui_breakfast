import 'package:breakfast_ui/models/category_model.dart';
import 'package:breakfast_ui/models/diet_model.dart';
import 'package:breakfast_ui/models/popular_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BreakFastPage extends StatefulWidget {
  const BreakFastPage({super.key});

  @override
  State<BreakFastPage> createState() => _BreakFastPageState();
}

class _BreakFastPageState extends State<BreakFastPage> {
  List<CategoryModel> categories = [];
  List<DietModel> diets = [];
  List<PopularDietsModel> popularDiets = [];

  void _getCategories() {
    categories = CategoryModel.getCategories();
  }

  void _getDiets() {
    diets = DietModel.getDiets();
  }

  void _getPopularDiets() {
    popularDiets = PopularDietsModel.getPopularDiets();
  }

  // void _getInitialInfo() {
  //   categories = CategoryModel.getCategories();
  //   diets = DietModel.getDiets();
  //   popularDiets = PopularDietsModel.getPopularDiets();
  // }

  @override
  void initState() {
    super.initState();
    _getCategories();
    _getDiets();
    _getPopularDiets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          searchField(),
          SizedBox(height: 30),
          Container(
            margin: EdgeInsets.only(left: 20),
            alignment: Alignment.centerLeft,
            child: Text(
              "Category",
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1D1617),
              ),
            ),
          ),
          SizedBox(height: 15),
          categorySection(),
          SizedBox(height: 30),
          Container(
            margin: EdgeInsets.only(left: 20),
            alignment: Alignment.centerLeft,
            child: Text(
              "Recommendation \n for Diet",
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1D1617),
              ),
            ),
          ),
          const SizedBox(height: 15),
          dietSection(),
          SizedBox(height: 30),
          Container(
            margin: EdgeInsets.only(left: 20),
            alignment: Alignment.centerLeft,
            child: Text(
              "Popular",
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1D1617),
              ),
            ),
          ),
          const SizedBox(height: 15),
          ListView.separated(
            shrinkWrap: true,
            itemCount: popularDiets.length,
            padding: EdgeInsets.only(left: 20, right: 20),
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: 25);
            },
            itemBuilder: (context, index) {
              return Container(
                height: 100,
                decoration: BoxDecoration(
                  color: popularDiets[index].boxIsSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: popularDiets[index].boxIsSelected
                      ? [
                          BoxShadow(
                            color: const Color(0xff1D1617),
                            offset: const Offset(0, 10),
                            blurRadius: 40,
                            spreadRadius: 0,
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SvgPicture.asset(popularDiets[index].iconPath),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          popularDiets[index].name,
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          '${popularDiets[index].level} | ${popularDiets[index].duration} | ${popularDiets[index].calorie}',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w200,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: SvgPicture.asset('assets/icons/button.svg', width: 30, height: 30),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  SizedBox dietSection() {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        itemCount: diets.length,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(left: 20, right: 20),
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(width: 25);
        },
        itemBuilder: (context, index) {
          return Container(
            width: 200,
            height: 240,
            decoration: BoxDecoration(
              color: diets[index].boxColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SvgPicture.asset(diets[index].iconPath),
                Text(
                  diets[index].name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '${diets[index].level} | ${diets[index].duration} | ${diets[index].calorie}',
                  style: const TextStyle(
                    color: Color(0xff7B6F72),
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Container(
                  height: 45,
                  width: 130,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        diets[index].viewIsSelected ? const Color(0xff92A3FD) : Colors.transparent,
                        diets[index].viewIsSelected ? const Color(0xff92A3FD) : Colors.transparent,
                        diets[index].viewIsSelected ? const Color(0xff92A3FD) : Colors.transparent,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                    child: Text(
                      'View',
                      style: TextStyle(
                        color: diets[index].viewIsSelected ? Colors.white : const Color(0xffC58BF2),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  SizedBox categorySection() {
    return SizedBox(
      height: 120,
      //color: Colors.green,
      child: ListView.separated(
        itemCount: categories.length,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(left: 20, right: 20),
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(width: 25);
        },
        itemBuilder: (context, index) {
          return Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: categories[index].boxColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(categories[index].iconPath),
                  ),
                ),
                Text(
                  categories[index].name,
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Container searchField() {
    return Container(
      margin: EdgeInsets.only(top: 40, left: 20, right: 20),
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(color: Color(0x1C1D1617), blurRadius: 40, spreadRadius: 0.0)],
      ),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.all(18),
          hintText: "Search Pancake",
          hintStyle: TextStyle(color: Color(0xFFDDDADA), fontSize: 14),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset("assets/icons/Search.svg"),
          ),
          // karena pada posisi kanan terdapat dua berarti ada row
          // coba lihat posisi row untuk ke kiri
          suffixIcon: SizedBox(
            width: 100,
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  VerticalDivider(
                    color: Color(0xFFDDDADA),
                    indent: 10,
                    endIndent: 10,
                    thickness: 0.5,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(5, 5, 12, 5),
                    child: SvgPicture.asset("assets/icons/Filter.svg"),
                  ),
                ],
              ),
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
    //short cut TextSearch 3
  }

  AppBar myAppBar() {
    return AppBar(
      title: Text(
        "Breakfast",
        style: TextStyle(fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.w700),
      ),
      backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: () {},
        child: Container(
          width: 32,
          height: 32,
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0xFFF7F8F8),
            borderRadius: BorderRadius.circular(10),
          ), // navigation bar
          child: SvgPicture.asset("assets/icons/arrow-left.svg", width: 20, height: 20),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            print("left click");
          },
          child: Container(
            width: 32,
            height: 32,
            margin: EdgeInsets.all(10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Color(0xFFF7F8F8),
              borderRadius: BorderRadius.circular(10),
            ), // navigation bar
            child: SvgPicture.asset("assets/icons/dots.svg", height: 5, width: 5),
          ),
        ),
      ],
    );
  }
}
