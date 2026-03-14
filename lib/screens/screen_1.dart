import 'package:flutter/material.dart';
import 'package:islami_project1/core/assets/assets_islami.dart';
import 'package:islami_project1/core/color/app_color.dart';
import 'package:islami_project1/core/styles/app_styles.dart';
import 'package:islami_project1/widget/widget_buldDot.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  int currentIndex = 0;

  final List<String> images = [
    AssetsIslami.screen_1,
    AssetsIslami.screen_2,
    AssetsIslami.screen_3,
    AssetsIslami.screen_4,
    AssetsIslami.screen_5,
  ];
  final List<String> descriptions = [
    " ",
    "We Are Very Excited To Have You In Our Community",
    "Read, and your Lord is the Most Generous",
    "Praise the name of your Lord, the Most High",
    "You can listen to the Holy Quran Radio through the application for free and easily",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.light_black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(AssetsIslami.up_screen_photo,),
              Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                child: Image.asset(images[currentIndex]),
              ),
              const SizedBox(height: 60,),
              Text(
                "Welcome To Islami",
                style: AppStyle.fount24BoldGold,
              ),
              const SizedBox(height: 10,),
              Center(
                child: Text(
                  descriptions[currentIndex],
                  style: AppStyle.fount20BoldGold,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (currentIndex > 0) {
                          setState(() {
                            currentIndex--;
                          });
                        }
                      },
                      child: Text("Back", style: AppStyle.fount16BoldGold,),
                    ),
                    Row(
                      children: List.generate(images.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              currentIndex = index;
                            });
                          },
                          child: buildDot(index == currentIndex),
                        );
                      }),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (currentIndex < images.length - 1) {
                          setState(() {
                            currentIndex++;
                          });
                        }
                      },
                      child: Text("Next", style: AppStyle.fount16BoldGold,),
                    ),
                  ],
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}