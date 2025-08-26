import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/app_routes.dart';
import 'package:spotify_clone/domain/ui_helper.dart';

class MyProfileNavPage extends StatefulWidget {
  String profilePicPath;
  MyProfileNavPage({required this.profilePicPath});

  @override
  State<MyProfileNavPage> createState() => _MyProfileNavPageState();
}

class _MyProfileNavPageState extends State<MyProfileNavPage> {
  List<Map<String, dynamic>> mPlaylists = [
    {
      "title": "Shazam",
      "likes": 7,
      "thumGroup": [
        "assets/images/first row/1.png",
        "assets/images/third row/2.png",
        "assets/images/first row/3.png",
        "assets/images/first row/4.png",
      ],
    },
    {
      "title": "Rock",
      "likes": 12,
      "thumGroup": [
        "assets/images/third row/2.png",
        "assets/images/third row/3.png",
        "assets/images/first row/4.png",
        "assets/images/third row/1.png",
      ],
    },
    {
      "title": "Dance",
      "likes": 15,
      "thumGroup": [
        "assets/images/first row/2.png",
        "assets/images/third row/1.png",
        "assets/images/first row/4.png",
        "assets/images/first row/3.png",
      ],
    },
  ];

  List<String> playListThumbnailPath = [
    "assets/images/first row/1.png",
    "assets/images/first row/2.png",
    "assets/images/first row/3.png",
    "assets/images/first row/4.png",
  ];

  PaletteGenerator? paletteGenerator;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initalizePaletteGenerator();
  }

  void initalizePaletteGenerator() async {
    paletteGenerator = await getColorPalette(widget.profilePicPath);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  paletteGenerator != null
                      ? HSLColor.fromColor(
                        paletteGenerator!.colors.toList()[2],
                      ).withLightness(0.25).toColor()
                      : Colors.black, // Deep teal blue
                  Colors.black, // Pure black
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [
                  0.0,
                  1.0,
                ], // Transition happens quickly like in image
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                mSpacer(mHeight: 30),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: SvgPicture.asset(
                          "assets/svg/Left-2.svg",
                          width: 25,
                          height: 25,
                          color: Colors.white,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.settings_nav_page);
                        },
                        child: Icon(Icons.more_horiz, color: Colors.white),
                      )
                    ],
                  ),
                ),
                mSpacer(mHeight: 15),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(widget.profilePicPath),
                    ),
                  ),
                ),
                mSpacer(mHeight: 30),
                ElevatedButton(
                  onPressed: () {},
                  child: Text("Edit Profile"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondaryBlackColor,
                    foregroundColor: Colors.white,
                    textStyle: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                mSpacer(mHeight: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text(
                          "23",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "PLAYLISTS",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "58",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "FOLLWERS",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          "43",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "FOLLWING",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                mSpacer(mHeight: 16),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Playlists",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  mSpacer(),
                  ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: mPlaylists.length,
                    itemBuilder: (_, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: SizedBox(
                          width: 56,
                          height: 56,
                          child: Wrap(
                            children:
                                (mPlaylists[index]['thumGroup'] as List<String>)
                                    .map(
                                      (eachImg) => Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage(eachImg),
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                          ),
                        ),
                        title: Text("${mPlaylists[index]['title']}"),
                        titleTextStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        subtitle: Text("${mPlaylists[index]['likes']} likes"),
                        subtitleTextStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                        trailing: Icon(
                          Icons.chevron_right_sharp,
                          color: Colors.grey,
                          size: 30,
                        ),
                      );
                    },
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text("See all Playlists"),
                    titleTextStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    trailing: Icon(
                      Icons.chevron_right_sharp,
                      color: Colors.grey,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
