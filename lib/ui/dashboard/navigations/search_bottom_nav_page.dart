import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/ui_helper.dart';
import 'package:spotify_clone/ui/custom_widgets/album_row_widget.dart';

class SearchBottomNavPage extends StatefulWidget {

  @override
  State<SearchBottomNavPage> createState() => _SearchBottomNavPageState();
}

class _SearchBottomNavPageState extends State<SearchBottomNavPage> {
  List<Map<String, dynamic>> mTopGenreList = [
    {"imgPath": "assets/images/first row/1.png", "name": "Pop"},
    {"imgPath": "assets/images/first row/2.png", "name": "Indie"},
    {"imgPath": "assets/images/first row/3.png", "name": "Rock"},
    {"imgPath": "assets/images/first row/4.png", "name": "Indie Pop"},
  ];

  List<Map<String, dynamic>> mPodcastList = [
    {"imgPath": "assets/images/third row/1.png", "name": "News & Polities"},
    {"imgPath": "assets/images/third row/2.png", "name": "Comedy"},
    {"imgPath": "assets/images/third row/3.png", "name": "Rock"},
    {"imgPath": "assets/images/third row/1.png", "name": "Rock"},
  ];

  List<Map<String, dynamic>> mBrowseAll = [
    {"imgPath": "assets/images/first row/1.png", "name": "Pop"},
    {"imgPath": "assets/images/first row/2.png", "name": "Indie"},
    {"imgPath": "assets/images/first row/3.png", "name": "Rock"},
    {"imgPath": "assets/images/first row/4.png", "name": "Indie Pop"},
    {"imgPath": "assets/images/third row/1.png", "name": "Pop"},
    {"imgPath": "assets/images/third row/2.png", "name": "Indie"},
    {"imgPath": "assets/images/third row/3.png", "name": "Rock"},
    {"imgPath": "assets/images/third row/1.png", "name": "Rock"},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              mSpacer(),
              titleUI(),
              mSpacer(mHeight: 14),
              searchBarUI(),
              mSpacer(mHeight: 14),
              topGenres(),
              mSpacer(mHeight: 14),
              popularPostcast(),
              mSpacer(mHeight: 14),
              browseAll(),
            ],
          ),
        ),
      ),
    );
  }

  Widget titleUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Search",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          SvgPicture.asset(
            "assets/svg/Component 31.svg",
            width: 21,
            height: 21,
          ),
        ],
      ),
    );
  }

  Widget searchBarUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 11.0),
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(11),
        ),
        child: TextField(
          cursorColor: AppColors.primaryColor,
          autofocus: false,
          decoration: InputDecoration(
            hintText: "Artist, sings, or podcasts",
            hintStyle: TextStyle(color: Colors.black),
            border: InputBorder.none,
            prefixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 0),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: SvgPicture.asset(
                "assets/svg/Search_Solid.svg",
                width: 22,
                height: 22,
              ),
            ),
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget topGenres() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Top Genres",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          mSpacer(),
          SizedBox(
            height: 120,
            child: ListView.builder(
              itemCount: mTopGenreList.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 11.0),
                  child: AlbumRowWidget(
                    thumbnailPath:  mTopGenreList[index]["imgPath"],
                    albumName: mTopGenreList[index]["name"],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget popularPostcast() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Popular Postcast Categories",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          mSpacer(),
          SizedBox(
            height: 120,
            child: ListView.builder(
              itemCount: mPodcastList.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 11.0),
                  child: AlbumRowWidget(
                    thumbnailPath: mPodcastList[index]["imgPath"],
                    albumName: mPodcastList[index]["name"],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget browseAll() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Broes All",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          mSpacer(),
          GridView.builder(
            itemCount: mBrowseAll.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 16/9,
              mainAxisSpacing: 11,
              crossAxisSpacing: 11,
            ),
            itemBuilder: (_, index) {
              return AlbumRowWidget(
                thumbnailPath:mBrowseAll[index]["imgPath"],
                albumName: mBrowseAll[index]["name"],
              );
            },
          ),
        ],
      ),
    );
  }
}
