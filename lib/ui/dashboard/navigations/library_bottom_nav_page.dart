import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/app_routes.dart';
import 'package:spotify_clone/ui/custom_widgets/my_library_liked_widget.dart';
import 'package:spotify_clone/ui/custom_widgets/type_chip_widget.dart';

import '../../../domain/ui_helper.dart';

class LibraryBottomNavPage extends StatelessWidget {
  List<String> mTypes = ["Playlists", "Artists", "Albums", "Podcasts & Shows"];

  List<Map<String, dynamic>> mLibraryList = [
    {"imgPath": "assets/images/first row/1.png", "title": "Lolo Zouai","subtitle":"Artist"},
    {"imgPath": "assets/images/first row/2.png", "title": "Lana Del Rey","subtitle":"Artist"},
    {"imgPath": "assets/images/first row/3.png", "title": "Marvin Gaye","subtitle":"Playlist Spotify"},
    {"imgPath": "assets/images/first row/4.png", "title": "Indie Pop","subtitle":"Artist"},
    {"imgPath": "assets/images/third row/1.png", "title": "Front Left","subtitle":"Song Childish Gambino"},
    {"imgPath": "assets/images/third row/2.png", "title": "Les","subtitle":"Artist"},
    {"imgPath": "assets/images/third row/3.png", "title": "Marvin","subtitle":"Artist"},
    {"imgPath": "assets/images/third row/1.png", "title": "Marvin","subtitle":"Artist"},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Column(
          children: [
            mSpacer(),
            titleUI(context),
            mSpacer(mHeight: 20),
            typeChipUI(),
            mSpacer(mHeight: 16),
            recentlyPlayedUI(),
            Expanded(child: SingleChildScrollView(
              child: Column(
                children: [
                  mSpacer(mHeight: 5),
                  MyLibraryLikedWidget(
                    isLeadingGradient: true,
                    mTitle: "Linked Songs",
                    mSubTitle: "Playlist | 58 songs",
                    mGradientColors: [
                      Color(0xff4A39EA),
                      Color(0xff868AE1),
                      Color(0xffB9D4DB),
                    ],
                  ),
                  mSpacer(mHeight: 5),
                  MyLibraryLikedWidget(
                    mTitle: "New Episodes",
                    mSubTitle: "updated 2 days ago",
                    mSolidColor: Color(0xff5E3B7A),
                    mLeadingIcon: Icons.notifications_active,
                    mLeadingIconColor: Colors.green,
                    isRadius: true,
                  ),
                  ListView.builder(
                    itemCount: mLibraryList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (_, index) {
                      return Column(
                        children: [
                          ListTile(
                            leading: Image.asset(
                              "${mLibraryList[index]["imgPath"]}",
                              width: 60,
                              height: 60,
                            ),
                            title: Text("${mLibraryList[index]["title"]}"),
                            subtitle:Text("${mLibraryList[index]["subtitle"]}"),
                            titleTextStyle: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            subtitleTextStyle: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          // mSpacer(mHeight: 6),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget titleUI(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Avatar with onTap
          Material(
            color: Colors.transparent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.myProfile_nav_page);
              },
              child: const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage("assets/images/user.png"),
              ),
            ),
          ),

          mSpacer(),

          // Title Text
          const Text(
            "Your Library",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          // Add icon with onTap
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(30),
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                // Add icon tapped logic
                print("Add icon tapped");
              },
              child: const Padding(
                padding: EdgeInsets.all(4.0),
                child: Icon(
                  Icons.add,
                  size: 35,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget typeChipUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: SizedBox(
        height: 33,
        child: ListView.builder(
          itemCount: mTypes.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, index) {
            return TypeChipWidget(typeName: mTypes[index]);
          },
        ),
      ),
    );
  }

  Widget recentlyPlayedUI() {
    return Padding(
      padding: const EdgeInsets.only(right:11,left: 11,bottom: 8,top: 0),
      child: Row(
        children: [
          Transform.translate(
            offset: Offset(8, 0),
            child: SvgPicture.asset(
              "assets/svg/arrow-down.svg",
              // width: 14,
              height: 14,
            ),
          ),
          SvgPicture.asset("assets/svg/arrow-up.svg", width: 14, height: 14),

          Text(
            "Recently Played",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 7),
            child: SvgPicture.asset(
              "assets/svg/Component 17.svg",
              color: Colors.white,
              width: 14,
              height: 14,
            ),
          ),
        ],
      ),
    );
  }
}
