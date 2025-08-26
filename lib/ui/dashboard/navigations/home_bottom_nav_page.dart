import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/app_routes.dart';
import 'package:spotify_clone/domain/ui_helper.dart';

class HomeBottomNavPage extends StatelessWidget {
  List<Map<String, dynamic>> mRecentlyPlayedList = [
    {"imgPath": "assets/images/first row/1.png", "name": "1(Remastered)"},
    {"imgPath": "assets/images/first row/2.png", "name": "Lana Del Rey"},
    {"imgPath": "assets/images/first row/3.png", "name": "Marvin Gaye"},
    {"imgPath": "assets/images/first row/4.png", "name": "Indie Pop"},
    {"imgPath": "assets/images/first row/1.png", "name": "1(Remastered)"},
    {"imgPath": "assets/images/first row/2.png", "name": "Lana Del Rey"},
    {"imgPath": "assets/images/first row/3.png", "name": "Marvin Gaye"},
    {"imgPath": "assets/images/first row/4.png", "name": "Indie Pop"},
  ];
  List<Map<String, dynamic>> mReviewList = [
    {
      "imgPath": "assets/images/second row/1.png",
      "name": "Your Top Songs 2025",
    },
    {
      "imgPath": "assets/images/second row/2.png",
      "name": "Your Artists Revealed",
    },
  ];
  List<Map<String, dynamic>> meditorPicksList = [
    {
      "imgPath": "assets/images/third row/1.png",
      "name": "Ed Sheeran, Big Sean,\nJuice WRLD, Post Malone",
    },
    {
      "imgPath": "assets/images/third row/2.png",
      "name": "Mitski, Tame Impala,\nGlass Animals, Charli XCX",
    },
    {"imgPath": "assets/images/third row/3.png", "name": ""},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Column(
          children: [
            mSpacer(
              mHeight: 5
            ),
            recentlyPlayedUI(context),
            mSpacer(mHeight: 14),
            recentlyPlayedListUI(),
            mSpacer(),
            reviewUI(),
            mSpacer(mHeight: 22),
            reviewListUI(),
            mSpacer(),
            editorPicksUI(),
          ],
        ),
      ),
    );
  }

  Widget recentlyPlayedUI(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11.0),
          child: Row(
            children: [
              Text(
                "Recently played",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              SvgPicture.asset(
                "assets/svg/bell_white.svg",
                width: 22,
                height: 22,
              ),
              mSpacer(mWidth: 20),
              SvgPicture.asset(
                "assets/svg/orientation lock_white.svg",
                width: 22,
                height: 22,
              ),
              mSpacer(mWidth: 20),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.settings_nav_page);
                },
                child: SvgPicture.asset(
                  "assets/svg/Settings-1.svg",
                  width: 24,
                  height: 24,
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget recentlyPlayedListUI() {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: mRecentlyPlayedList.length,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11.0),
            child: Column(
              children: [
                Image.asset(
                  mRecentlyPlayedList[index]["imgPath"],
                  width: 100,
                  height: 100,
                ),
                mSpacer(mHeight: 8),
                Text(
                  mRecentlyPlayedList[index]["name"],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget reviewUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Row(
        children: [
          Image.asset(
            "assets/images/Screen Shot 2021-12-07 at 12.39 1.png",
            width: 55,
            height: 55,
          ),
          mSpacer(),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "#SPOTIFYWRAPPER",
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
                Text(
                  "Your 2025 in review",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget reviewListUI() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mReviewList.length,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  mReviewList[index]["imgPath"],
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
                mSpacer(mHeight: 8),
                Text(
                  mReviewList[index]["name"],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget editorPicksUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal:11.0),
          child: Text(
            "Editor's Picks",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        mSpacer(mHeight: 7),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: meditorPicksList.length,
            itemBuilder: (_, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 11.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      meditorPicksList[index]["imgPath"],
                      width: 150,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                    mSpacer(mHeight: 8),
                    Text(
                      meditorPicksList[index]["name"],
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }




}
