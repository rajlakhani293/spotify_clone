import 'dart:math';

import 'package:flutter/material.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/ui_helper.dart';
import 'package:spotify_clone/ui/custom_widgets/my_rounded_img_card.dart';
import 'package:spotify_clone/ui/dashboard/dashboard_screen.dart';

import '../../domain/app_routes.dart';
import '../custom_widgets/my_custom_rounded_btn.dart';

class ChoosePodcastPage extends StatelessWidget {
  List<List<Map<String, dynamic>>> mPodcast = [
    [
      {
        "imgPath": "assets/images/artist.jpeg",
        "name": "Billie",
        "isBlackBg": false,
        "isSpotifyOriginal": false,
      },
      {
        "imgPath": "assets/images/artist2.jpeg",
        "name": "Ariana",
        "isBlackBg": false,
        "isSpotifyOriginal": true,
      },
      {"imgPath": "", "name": "More in Stories"},
    ],
    [
      {
        "imgPath": "assets/images/Afterburner.png",
        "name": "Afterburner",
        "isBlackBg": true,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/Anthem of the Peaceful Army.png",
        "name": "Anthem",
        "isBlackBg": false,
        "isSpotifyOriginal": false,
      },
      {"imgPath": "", "name": "More in Crime"},
    ],
    [
      {
        "imgPath": "assets/images/Bryce Vine.png",
        "name": "Bryce Vine",
        "isBlackBg": false,
        "isSpotifyOriginal": false,
      },
      {
        "imgPath": "assets/images/Chon.png",
        "name": "Chon",
        "isBlackBg": false,
        "isSpotifyOriginal": false,
      },
      {"imgPath": "", "name": "More in Relationships"},
    ],
    [
      {
        "imgPath": "assets/images/Dance Gavin Dance - Members.png",
        "name": "Dance Gavin",
        "isBlackBg": true,
        "isSpotifyOriginal": false,
      },
      {
        "imgPath": "assets/images/Self Titled.png",
        "name": "Self Titled",
        "isBlackBg": true,
        "isSpotifyOriginal": true,
      },
      {"imgPath": "", "name": "More in Finance"},
    ],
    [
      {
        "imgPath": "assets/images/Default.png",
        "name": "Default",
        "isBlackBg": false,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/From the Fires.png",
        "name": "From the Fires",
        "isBlackBg": true,
        "isSpotifyOriginal": false,
      },
      {"imgPath": "", "name": "More in Health"},
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: Text(
                  "Now Choose Some Podcasts.",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                  ),
                ),
              ),
              mSpacer(),
              SizedBox(
                height: 50,
                child: TextField(decoration: getSearchTextFieldDecoration()),
              ),
              mSpacer(mHeight: 21),
              Expanded(
                child: Stack(
                  children: [
                    ListView.builder(
                      itemCount: mPodcast.length,
                      itemBuilder: (_, index) {
                        return Container(
                          padding: EdgeInsets.only(bottom: 11),
                          height: 160,
                          child: ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: mPodcast[index].length,
                            itemBuilder: (_, childIndex) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16.0),
                                child: Column(
                                  children: [
                                    childIndex == 2
                                        ? Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          width: 115,
                                          height: 115,
                                          child: Center(
                                            child: Text(
                                              mPodcast[index][childIndex]['name'],
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              11,
                                            ),
                                            color:
                                                Colors.primaries[Random()
                                                    .nextInt(
                                                      Colors.primaries.length,
                                                    )],
                                          ),
                                        )
                                        : MyRoundedImgCard(
                                          mWidth: 115,
                                          mHeight: 115,
                                          imgPath:
                                              mPodcast[index][childIndex]['imgPath'],
                                          isBlackBg:
                                              mPodcast[index][childIndex]["isBlackBg"],
                                          isSpotifyOriginal:
                                              mPodcast[index][childIndex]["isSpotifyOriginal"],
                                        ),
                                    mSpacer(),
                                    Text(
                                      childIndex == 2
                                          ? ""
                                          : mPodcast[index][childIndex]['name'],
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 180,
                        child: Center(
                          child: MyCustomRoundedBtn(
                            mWidth: 100,
                            text: "Done",
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DashBoardPage(),
                                ),
                              );
                            },
                          ),
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              // Colors.black.withOpacity(0.3),
                              Colors.black.withOpacity(0.7),
                            ],
                            stops: [0.05, 0.8],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
