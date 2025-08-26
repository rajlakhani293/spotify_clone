import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/ui_helper.dart';

class SettingsNavPage extends StatelessWidget {

  List<String> mSettingList = [
    "Account",
    "Data Saver",
    "Languages",
    "Playback",
    "Explicit Content",
    "Devices",
    "Car",
    "Social",
    "Voice Assistant & Apps",
    "Audio Quality",
    "Storage"
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            mSpacer(mHeight: 35),
            SizedBox(
              height: 50,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: SvgPicture.asset(
                        "assets/svg/Left-2.svg",
                        width: 25,
                        height: 25,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const Center(
                    child: Text(
                      "Settings",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage("assets/images/user.png"),
                  ),
                ),
              ),
              contentPadding: EdgeInsets.zero,
              title: Text("Maya"),
              titleTextStyle: TextStyle(color: Colors.white, fontSize: 16),
              subtitle: Text("View Profile"),
              subtitleTextStyle: TextStyle(color: Colors.white70, fontSize: 12),
              trailing: Icon(
                Icons.chevron_right_sharp,
                color: Colors.grey,
                size: 30,
              ),
            ),

            Expanded(
              child: ListView.builder(

                itemCount: mSettingList.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text("${mSettingList[index]}"),
                    titleTextStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    trailing: Icon(
                      Icons.chevron_right_sharp,
                      color: Colors.grey,
                      size: 30,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
