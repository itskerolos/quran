import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_quran/core/utils/color_guide.dart';
import 'package:my_quran/core/utils/font_guide.dart';
import 'package:my_quran/core/utils/screen_size.dart';
import 'package:my_quran/features/home/presentation/cubit/get_next_pray_cubit.dart';
import 'package:my_quran/features/home/presentation/pages/home_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});
  static const String routName = "on_boarding_screen";
  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return Scaffold(
      body: Column(
        children: [
          Spacer(flex: 2),
          SizedBox(width: ScreenSize.width),
          Image.asset(
            "assets/images/quran 1.png",
            width: ScreenSize.width * 0.39733,
            height: ScreenSize.height * 0.292353,
            fit: BoxFit.cover,
          ),
          Text(
            "My Quran",
            style: TextStyle(
              color: ColorGuide.primaryColor,
              fontSize: ScreenSize.height * 0.055,
              fontWeight: FontWeight.w700,
              fontFamily: FontGuide.poppins,
            ),
          ),
          Text(
            "Read the Quran Easily",
            style: TextStyle(
              color: ColorGuide.secondaryColor,
              fontSize: ScreenSize.height * 0.03,
              fontWeight: FontWeight.w400,
              fontFamily: FontGuide.poppins,
            ),
          ),
          Spacer(flex: 4),
          MaterialButton(
            color: ColorGuide.primaryColor,
            padding: EdgeInsets.symmetric(
              vertical: ScreenSize.height * 0.015,
              horizontal: ScreenSize.width * 0.1,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            onPressed: () {
              BlocProvider.of<GetNextPrayCubit>(context).getNextPray();
              Navigator.pushReplacementNamed(context, HomeScreen.routeName);
            },
            child: Text(
              "Read Now",
              style: TextStyle(
                color: Colors.white,
                fontSize: ScreenSize.height * 0.03,
                fontWeight: FontWeight.w400,
                fontFamily: FontGuide.poppins,
              ),
            ),
          ),
          Spacer(flex: 1),
        ],
      ),
    );
  }
}
