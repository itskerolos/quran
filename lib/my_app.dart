import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_quran/features/home/presentation/cubit/get_next_pray_cubit.dart';
import 'package:my_quran/features/home/presentation/pages/home_screen.dart';
import 'package:my_quran/features/home/presentation/pages/on_boarding_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=>GetNextPrayCubit()),
        BlocProvider(create: (context)=>GetNextPrayCubit()),

      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          OnBoardingScreen.routName: (context) => OnBoardingScreen(),
          HomeScreen.routeName:(context)=> HomeScreen(),
      
          },
        initialRoute: OnBoardingScreen.routName,
      ),
    );
  }
}
