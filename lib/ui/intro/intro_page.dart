import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_clone/domain/app_colors.dart';
import 'package:spotify_clone/domain/app_routes.dart';
import 'package:spotify_clone/domain/ui_helper.dart';
import 'package:spotify_clone/ui/custom_widgets/my_custom_rounded_btn.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SizedBox(
        child: Stack(
          children: [
            Image.asset("assets/images/intro_bg.png"),
            // Container(),
            Align(
              alignment: Alignment.bottomCenter,
              child: bottomLoginUI(context),
            )
          ],
        ),
      ),

    );
  }

  Widget bottomLoginUI(BuildContext context) => Container(
    padding: EdgeInsets.only(bottom: 50),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // logo
        SvgPicture.asset("assets/logo/Logo.svg"),
        mSpacer(),
        Text(
          'Million of Songs.\nFree on Spotify.',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,) ,textAlign: TextAlign.center,
        ),

        mSpacer(),
        // SignUp
        MyCustomRoundedBtn(
          text: "Sign UP Free",
          bgColor: AppColors.primaryColor,
          onTap: (){
            Navigator.pushNamed(context, AppRoutes.create_account_page);
          },
        ),
        mSpacer(),
        // Google
        MyCustomRoundedBtn(
          isOutlined: true,
          mIconPath: "assets/logo/Google.svg",
          text: "Continue With Google",
          bgColor: AppColors.primaryColor,
          textColor: Colors.white,
          onTap: () {},
        ),
        mSpacer(),
        // Facebook
        MyCustomRoundedBtn(
          isOutlined: true,
          mIconPath: "assets/logo/facebook.svg",
          text: "Continue With Facebook",
          bgColor: AppColors.primaryColor,
          textColor: Colors.white,
          onTap: () {},
        ),
        mSpacer(),
        // Apple
        MyCustomRoundedBtn(
          isOutlined: true,
          mIconPath: "assets/logo/Apple.svg",
          text: "Continue With Apple",
          bgColor: AppColors.primaryColor,
          textColor: Colors.white,
          onTap: () {},
        ),
        mSpacer(),
        // MyCustomRoundedBtn(
        //   text: "Log in",
        //   bgColor: AppColors.blackColor,
        //   textColor: Colors.white,
        //   onTap: (){
        //   },
        // ),
        TextButton(
          onPressed: () {},
          child: Text(
            'Login',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    ),
  );
}
