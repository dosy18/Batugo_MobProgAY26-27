import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
<<<<<<< HEAD
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/custom_text.dart';
=======
import '../widgets/custom_text.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
>>>>>>> 7b76812 (Initial Flutter commit)

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

<<<<<<< HEAD
=======
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

>>>>>>> 7b76812 (Initial Flutter commit)
  String _getAppBarTitle() {
    switch (_selectedIndex) {
      case 1:
        return 'Notifications';
      case 2:
        return 'Michael Batugo';
      default:
        return 'facebook';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
<<<<<<< HEAD
        shadowColor: FB_TEXT_COLOR_WHITE,
=======
        backgroundColor: Colors.white,
>>>>>>> 7b76812 (Initial Flutter commit)
        elevation: 2,
        title: CustomText(
          text: _getAppBarTitle(),
          fontSize: ScreenUtil().setSp(25),
<<<<<<< HEAD
          color: _selectedIndex == 1 ? Colors.black : FB_PRIMARY,
          fontFamily: 'Klavika',
=======
          color: FB_PRIMARY,
>>>>>>> 7b76812 (Initial Flutter commit)
          fontWeight: FontWeight.bold,
        ),
      ),
      body: PageView(
        controller: _pageController,
<<<<<<< HEAD
        children: const <Widget>[
=======
        children: const [
>>>>>>> 7b76812 (Initial Flutter commit)
          NewsFeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
<<<<<<< HEAD
        showSelectedLabels: false, // selected item
        showUnselectedLabels: false, // unselected item
        onTap: _onTappedBar,
=======
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
          _pageController.jumpToPage(value);
        },
>>>>>>> 7b76812 (Initial Flutter commit)
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
<<<<<<< HEAD
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
=======
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
>>>>>>> 7b76812 (Initial Flutter commit)
        ],
        selectedItemColor: FB_PRIMARY,
        currentIndex: _selectedIndex,
      ),
    );
  }
<<<<<<< HEAD

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
=======
}
>>>>>>> 7b76812 (Initial Flutter commit)
