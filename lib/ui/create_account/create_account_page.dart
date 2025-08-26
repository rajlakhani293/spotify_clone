import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/app_routes.dart';
import 'package:spotify_clone/domain/ui_helper.dart';
import 'package:spotify_clone/ui/custom_widgets/my_custom_rounded_btn.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  int selectedIndex = 0;

  List<Widget> allPages = [];

  bool isPP1Selected = true;
  bool isPP2Selected = false;


  @override
  void initState() {
    super.initState();
    allPages = [stepOneUi(), stepTwoUi(), stepThreeUi(), stepFourUi()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        centerTitle: true,
        title: Text(
          "Create Account",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: InkWell(
          onTap: () {
           if(selectedIndex > 0){
             selectedIndex--;
             setState(() {
             });
           }else{
             Navigator.pop(context);
           }
          },
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: SvgPicture.asset("assets/svg/Left.svg", color: Colors.white),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            allPages[selectedIndex],
            mSpacer(
              mHeight: 20
            ),
            MyCustomRoundedBtn(
              mWidth: selectedIndex<3 ? 100 : 200,
              text: selectedIndex<3 ? "Next" : "Create an Account",
              onTap: () {
              if(selectedIndex < 3){
                selectedIndex++;
                setState(() {});
              } else {
                Navigator.pushNamed(context, AppRoutes.choose_artist_page);
              }
              },

            ),
            if (selectedIndex == 3) mSpacer(
              mHeight: 50
            ),
          ],
        ),
      ),
    );
  }

  Widget stepOneUi() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "What's your email?",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
      ),

      TextField(
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        decoration: getCreateAccTextFieldDecoration(),
      ),
      mSpacer(mHeight: 7),
      Text(
        "You'll need to confirm this email later.",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    ],
  );

  Widget stepTwoUi() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Create a Password",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
      ),

      TextField(
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        decoration: getCreateAccTextFieldDecoration(),
      ),
      mSpacer(mHeight: 7),
      Text(
        "Use at least 8 characters.",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    ],
  );

  Widget stepThreeUi() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "What's Your Gender",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
      ),
      mSpacer(),
      Align(
        alignment: Alignment.center,
        child: Wrap(
          alignment: WrapAlignment.center,
          runAlignment: WrapAlignment.center,
          runSpacing: 11,
          spacing: 11,
          children: [
            MyCustomRoundedBtn(
              onTap: () {},
              text: "Male",
              isOutlined: true,
              textColor: Colors.white,
              mWidth: 110,
              mHeight: 40,
            ),
            MyCustomRoundedBtn(
              onTap: () {},
              text: "Female",
              isOutlined: true,
              textColor: Colors.white,
              mWidth: 110,
              mHeight: 40,
            ),
            MyCustomRoundedBtn(
              onTap: () {},
              text: "Other",
              isOutlined: true,
              textColor: Colors.white,
              mWidth: 110,
              mHeight: 40,
            ),
            MyCustomRoundedBtn(
              onTap: () {},
              text: "Not Prefer to Say",
              isOutlined: true,
              textColor: Colors.white,
              mHeight: 40,
            ),
          ],
        ),
      ),
    ],
  );

  Widget stepFourUi() => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "What's your Name?",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),

        TextField(
          style: TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          decoration: getCreateAccTextFieldDecoration(),
        ),
        mSpacer(mHeight: 7),
        Text(
          "This appears on your spotify profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(vertical: 14),
          child: Divider(color: AppColors.greyColor),
        ),
        Text(
          'By Tapping on "Create Account", You agree to spotify Terms of Use.',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 11),
          child: Text(
            'Terms of Use',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        Text(
          'To learn more about how Spotify collect, uses, shares and protects your personal data, Please see the Spotify Privacy Policy.',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(vertical: 14),
          child: Text(
            'Privacy Policy',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),

        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(
            "Please send me news and offers from Spotify",
            style: TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          value: isPP1Selected,
            onChanged: (value) {
              setState(() {
                isPP1Selected = value!;
              });
            }
        ),

        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(
            "Share my registration data with Spotify's content providers for marketing purposes.",
            style: TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          value: isPP2Selected,
            onChanged: (value) {
              setState(() {
                isPP2Selected = !isPP2Selected;  // toggle karo true/false
              });
            }
        ),

      ],
    ),
  );
}
