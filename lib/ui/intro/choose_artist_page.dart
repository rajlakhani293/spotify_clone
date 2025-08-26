import 'package:flutter/material.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/app_routes.dart';
import 'package:spotify_clone/domain/ui_helper.dart';
import 'package:spotify_clone/ui/custom_widgets/my_circular_img_bg.dart';
import '../custom_widgets/my_custom_rounded_btn.dart';

class ChooseArtistPage extends StatefulWidget {
  @override
  State<ChooseArtistPage> createState() => _ChooseArtistPageState();
}

class _ChooseArtistPageState extends State<ChooseArtistPage> {
  List<int> selecedArtist = [];

  List<Map<String, dynamic>> mArtist = [
    {"imgPath": "assets/images/artist.jpeg", "name": "Billie"},
    {"imgPath": "assets/images/artist2.jpeg", "name": "Ariana"},
    {"imgPath": "assets/images/Afterburner.png", "name": "Afterburner"},
    {
      "imgPath": "assets/images/Anthem of the Peaceful Army.png",
      "name": "Anthem",
    },
    {"imgPath": "assets/images/Bryce Vine.png", "name": "Bryce Vine"},
    {"imgPath": "assets/images/Chon.png", "name": "Chon"},
    {
      "imgPath": "assets/images/Dance Gavin Dance - Members.png",
      "name": "Dance Gavin",
    },
    {"imgPath": "assets/images/Self Titled.png", "name": "Self Titled"},
    {"imgPath": "assets/images/Default.png", "name": "Default"},
    {"imgPath": "assets/images/From the Fires.png", "name": "From the Fires"},
    {"imgPath": "assets/images/intro_bg.png", "name": "intro_bg"},
    {"imgPath": "assets/images/Members.png", "name": "Members"},
    {"imgPath": "assets/images/MGK.png", "name": "MGK"},
    {"imgPath": "assets/images/Mothership.png", "name": "Mothership"},
    {"imgPath": "assets/images/The Office.png", "name": "The Office"},
    {"imgPath": "assets/images/Time Bomb.png", "name": "Time Bomb"},
    {"imgPath": "assets/images/Tycho.png", "name": "Tycho"},
    {"imgPath": "assets/images/artist.jpeg", "name": "Billie"},
    {"imgPath": "assets/images/artist2.jpeg", "name": "Ariana"},
    {"imgPath": "assets/images/Afterburner.png", "name": "Afterburner"},
    {
      "imgPath": "assets/images/Anthem of the Peaceful Army.png",
      "name": "Anthem",
    },
    {"imgPath": "assets/images/Bryce Vine.png", "name": "Bryce Vine"},
    {"imgPath": "assets/images/Chon.png", "name": "Chon"},
    {
      "imgPath": "assets/images/Dance Gavin Dance - Members.png",
      "name": "Dance Gavin",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: Text(
                  "Choose 3 or more artists you like.",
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
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:  8.0),
                      child: GridView.builder(
                        itemCount: mArtist.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 11,
                          crossAxisSpacing: 11,
                          childAspectRatio: 9 / 10,
                        ),
                        itemBuilder: (_, index) {
                          return InkWell(
                            onTap: () {
                              if (!selecedArtist.contains(index)) {
                                selecedArtist.add(index);
                                setState(() {});
                              } else {
                                selecedArtist.remove(index);
                                setState(() {});
                              }
                            },
                            child: Column(
                              children: [
                                MyCircularImgBg(
                                  imgPath: mArtist[index]['imgPath'],
                                  isSelected: selecedArtist.contains(index),
                                ),
                                mSpacer(),
                                Text(
                                  mArtist[index]['name'],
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
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Stack(
                        children: [
                          // Gradient overlay — doesn't block touches
                          IgnorePointer(
                            ignoring: true,
                            child: Container(
                              width: double.infinity,
                              height: 180,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.7),
                                  ],
                                  stops: [0.05, 0.8],
                                ),
                              ),
                            ),
                          ),

                          // Next Button — interactive
                          if (selecedArtist.length >= 3)
                            Positioned(
                              bottom: 30,
                              left: 0,
                              right: 0,
                              child: AnimatedOpacity(
                                duration: Duration(milliseconds: 500),
                                opacity: selecedArtist.length >= 3 ? 1.0 : 0.0,
                                curve: Curves.easeInOut,
                                child: AnimatedSlide(
                                  duration: Duration(milliseconds: 500),
                                  offset: selecedArtist.length >= 3 ? Offset(0, 0) : Offset(0, 0.3),
                                  curve: Curves.easeInOut,
                                  child: Center(
                                    child: IgnorePointer(
                                      ignoring: selecedArtist.length < 3,
                                      child: MyCustomRoundedBtn(
                                        mWidth: 100,
                                        text: "Next",
                                        onTap: () {
                                          Navigator.pushNamed(context, AppRoutes.choose_podcast_page);
                                        },
                                      ),
                                    ),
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
            ],
          ),
        ),
      ),
    );
  }
}
