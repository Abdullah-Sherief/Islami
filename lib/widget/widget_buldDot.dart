import 'package:flutter/cupertino.dart';
import'package:islami_project1/core/color/app_color.dart';

Widget buildDot(bool isActive) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 9),
    width: isActive ? 20 : 8,
    height: 8,
    decoration: BoxDecoration(
      color: isActive ? AppColor.gold : AppColor.gray,
      borderRadius: BorderRadius.circular(10),
    ),
  );
}