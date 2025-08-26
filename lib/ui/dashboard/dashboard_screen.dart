import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/ui_helper.dart';
import 'package:spotify_clone/ui/custom_widgets/my_compact_music_player_widget.dart';
import 'package:spotify_clone/ui/dashboard/navigations/home_bottom_nav_page.dart';
import 'package:spotify_clone/ui/dashboard/navigations/library_bottom_nav_page.dart';
import 'package:spotify_clone/ui/dashboard/navigations/search_bottom_nav_page.dart';

class DashBoardPage extends StatefulWidget {
  const DashBoardPage({super.key});

  @override
  State<DashBoardPage> createState() => _DashBoardPageState();
}

class _DashBoardPageState extends State<DashBoardPage> {
  PaletteGenerator? paletteGenerator;
  double currentValue = 34;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    initializePaletteGenerator();
  }

  initializePaletteGenerator() async {
    paletteGenerator = await getColorPalette("assets/images/first row/1.png");
  }

  int selectedBottomIndex = 0;

  List<Widget> mBottomNavPage = [
    HomeBottomNavPage(),
    SearchBottomNavPage(),
    LibraryBottomNavPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: mBottomNavPage[selectedBottomIndex],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: InkWell(
              onTap: () {
                // bottom sheet
                showModalBottomSheet(
                  isScrollControlled: true,
                  context: context,
                  builder: (_) {
                    return Container(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.16, 1.0],
                          colors: [
                            HSLColor.fromColor(
                              paletteGenerator!.dominantColor!.color,
                            ).withLightness(0.34).toColor(),
                            Colors.black87,
                          ],
                        ),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            children: [
                              mSpacer(mHeight: 50),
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
                                        "assets/svg/Down.svg",
                                        width: 25,
                                        height: 25,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "1(Remastered)",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    Icon(Icons.more_horiz, color: Colors.white),
                                  ],
                                ),

                              ),
                              mSpacer(),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.asset(
                                    "assets/images/first row/1.png",
                                  ),
                                ),
                              ),
                              mSpacer(mHeight: 16),
                              Column(
                                children: [
                                  ListTile(
                                    title: Text(
                                      "From Me to you - Mono / Remastered",
                                      maxLines: 1,

                                      softWrap: false,
                                    ),
                                    titleTextStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      overflow: TextOverflow.fade,
                                    ),
                                    subtitle: Text("The Beatles"),
                                    subtitleTextStyle: TextStyle(
                                      color: Colors.grey,
                                    ),
                                    trailing: Icon(
                                      Icons.favorite_border,
                                      color: Colors.white,
                                      size: 26,
                                    ),
                                  ),
                                  StatefulBuilder(
                                    builder: (_, setState) {
                                      return SliderTheme(
                                        data: SliderThemeData(
                                          overlayShape:
                                              SliderComponentShape.noOverlay,
                                        ),
                                        child: Slider(
                                          activeColor: Colors.white,
                                          thumbColor: Colors.white,
                                          inactiveColor: Colors.grey,
                                          min: 0,
                                          max: 100,
                                          value: currentValue,
                                          onChanged: (value) {
                                            currentValue = value;
                                            setState(() {});
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "0.38",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white70,
                                          ),
                                        ),
                                        Text(
                                          "-1.18",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white70,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  mSpacer(),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SvgPicture.asset(
                                          "assets/svg/Shuffle_white.svg",
                                          width: 22,
                                          height: 22,
                                        ),
                                        SvgPicture.asset(
                                          "assets/svg/Back-1.svg",
                                          width: 36,
                                          height: 36,
                                        ),
                                        StatefulBuilder(
                                          builder: (context, ss) {
                                            return InkWell(
                                              onTap: () {
                                                isPlaying = !isPlaying;
                                                ss((){
                                                });
                                              },
                                              child: Icon(isPlaying ? Icons.pause_circle_filled_sharp : Icons.play_circle_fill_rounded,
                                                color: Colors.white,
                                                size: 75,
                                              ),
                                            );
                                          },
                                        ),
                                        SvgPicture.asset(
                                          "assets/svg/Forward_white.svg",
                                          width: 36,
                                          height: 36,
                                        ),
                                        SvgPicture.asset(
                                          "assets/svg/Repeat_white.svg",
                                          width: 22,
                                          height: 22,
                                          color: AppColors.primaryColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                  mSpacer(),
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment : CrossAxisAlignment.center,
                                      children: [
                                        mSpacer(),
                                        Icon(Icons.bluetooth, color: Colors.green, size: 14),
                                        Text("Cmf Buds", style: TextStyle(color: Colors.green, fontSize: 12),),
                                        Spacer(),
                                        SvgPicture.asset("assets/svg/Share-1.svg", width: 25, height: 25),
                                        mSpacer(mWidth: 25),
                                        SvgPicture.asset("assets/svg/ic_playlist.svg", width: 25, height: 25),
                                      ],
                                    ),
                                  )



                                ],
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              padding:EdgeInsets.all(11),
                              margin: EdgeInsets.symmetric(horizontal: 20),
                              height: 70,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: Color(0xffD8672A),
                                borderRadius: BorderRadius.vertical(top: Radius.circular(7))
                              ),
                              child: 
                              Row(
                                children: [
                                  Text("Lyrics",style: TextStyle(color: Colors.white,fontSize: 16),),
                                  Container(
                                    padding:EdgeInsets.symmetric(vertical: 7),
                                    width:88,
                                    child: Row(
                                      children: [
                                        Text("MORE",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize:12 ),),
                                       SvgPicture.asset("assets/svg/Full Screen-2.svg",width: 15,height: 15,)
                                      ],
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xff6b3311).withOpacity(0.6),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  )
                                ],
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                              ),


                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: MyCompactMusicPlayerWidget(
                songTitle: "From Me to you - Mono / Remastered",
                aLbumTitle: "The Beatles",
                thumbnailPath: "assets/images/first row/1.png",
                isBluetooth: true,
                bluetoothName: "Cmf Buds",
              ),
            ),
          ),
        ],
      ),
      backgroundColor: AppColors.blackColor,
      bottomNavigationBar: BottomNavigationBar(
        elevation: 11,
        currentIndex: selectedBottomIndex,
        iconSize: 11,
        selectedLabelStyle: TextStyle(color: AppColors.whiteColor),
        unselectedLabelStyle: TextStyle(color: AppColors.greyColor),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        backgroundColor: AppColors.secondaryBlackColor,

        onTap: (value) {
          selectedBottomIndex = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/png/Home_Solid.png",
              width: 20,
              height: 20,
              color: Colors.grey,
            ),
            label: "Home",
            activeIcon: Image.asset(
              "assets/png/Home_outline.png",
              width: 20,
              height: 20,
              color: Colors.white,
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/png/Search_Solid.png",
              width: 20,
              height: 20,
              color: Colors.grey,
            ),
            label: "Search",
            activeIcon: Image.asset(
              "assets/png/Search_Solid.png",
              width: 20,
              height: 20,
              color: Colors.white,
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/png/Library_Solid.png",
              width: 20,
              height: 20,
              color: Colors.grey,
            ),
            label: "Library",
            activeIcon: Image.asset(
              "assets/png/Library_Solid.png",
              width: 20,
              height: 20,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
