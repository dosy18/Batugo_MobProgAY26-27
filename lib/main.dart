import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
<<<<<<< HEAD
import '/screens/home_screen.dart';
import '/screens/newsfeed_screen.dart';
=======

import 'screens/home_screen.dart';
>>>>>>> 7b76812 (Initial Flutter commit)

void main() => runApp(const BatugoFacebook());

class BatugoFacebook extends StatelessWidget {
  const BatugoFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
<<<<<<< HEAD
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Replication',
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/home': (context) => const HomeScreen(),
          },
=======
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomeScreen(),
>>>>>>> 7b76812 (Initial Flutter commit)
        );
      },
    );
  }
<<<<<<< HEAD
} 
=======
}
>>>>>>> 7b76812 (Initial Flutter commit)
