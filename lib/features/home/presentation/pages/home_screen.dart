import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:my_quran/core/utils/color_guide.dart';
import 'package:my_quran/core/utils/font_guide.dart';
import 'package:my_quran/core/utils/screen_size.dart';
import 'package:my_quran/features/home/presentation/cubit/get_next_pray_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String routeName = "HomeScreen";

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetNextPrayCubit, GetNextPrayState>(
      builder: (context, state) {
        if (state is GetNextPrayLoading) {
          return Scaffold(
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: ScreenSize.height * 0.02),
                  child: Row(
                    children: [
                      Expanded(
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      Expanded(
                        child: Image.asset(
                          "assets/images/image 4.png",
                          width: ScreenSize.width * 0.552,
                          height: ScreenSize.height * 0.2938,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else if (state is GetNextPraySuccess) {
          return Scaffold(
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: ScreenSize.height * 0.02),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: ScreenSize.height * 0.01,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "My Quran",
                                style: TextStyle(
                                  color: ColorGuide.primaryColor,
                                  fontSize: ScreenSize.height * 0.038,
                                  fontFamily: FontGuide.poppins,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Read the Quran Easily",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: ScreenSize.height * 0.025,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: FontGuide.poppins,
                                ),
                              ),
                              Text(
                                DateFormat("HH:mm").format(DateTime.now()),
                                style: TextStyle(
                                  fontSize: ScreenSize.height * 0.04,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: FontGuide.poppins,
                                ),
                              ),
                              Text(
                                "${state.nextPrayModel.month} ${state.nextPrayModel.day}, ${state.nextPrayModel.year}",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: ScreenSize.height * 0.017,
                                  fontFamily: FontGuide.poppins,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: ScreenSize.height * 0.002),
                              MaterialButton(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                onPressed: () {},
                                color: ColorGuide.primaryColor,
                                padding: EdgeInsets.symmetric(
                                  vertical: ScreenSize.height * 0.009,
                                  horizontal: ScreenSize.width * 0.1,
                                ),
                                child: Text(
                                  "${state.nextPrayModel.nextPray.entries.first.key} : ${state.nextPrayModel.nextPray.entries.first.value} ",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: ScreenSize.height * 0.02,
                                    fontFamily: FontGuide.poppins,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Image.asset(
                          "assets/images/image 4.png",
                          width: ScreenSize.width * 0.552,
                          height: ScreenSize.height * 0.2938,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else if (state is GetNextPrayError) {
          return Scaffold(
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: ScreenSize.height * 0.02),
                  child: Row(
                    children: [
                      Expanded(child: Center(child: Text(state.message))),
                      Expanded(
                        child: Image.asset(
                          "assets/images/image 4.png",
                          width: ScreenSize.width * 0.552,
                          height: ScreenSize.height * 0.2938,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else {
          return Scaffold(
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: ScreenSize.height * 0.02),
                  child: Row(
                    children: [
                      Expanded(child: Center(child: Text("Error"))),
                      Expanded(
                        child: Image.asset(
                          "assets/images/image 4.png",
                          width: ScreenSize.width * 0.552,
                          height: ScreenSize.height * 0.2938,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
