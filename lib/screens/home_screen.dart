import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart'; // LAB 3A: the new Profile screen.

// The main screen: an app bar and a bottom navigation bar.
// Tapping a tab shows its page and updates the AppBar title.

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Tabs (5). LAB 3A: the last tab "Menu" was replaced by Profile.
  // Each page matches one nav item,
  // in the same order as the BottomNavigationBarItems below.
  static const List<Widget> _pages = <Widget>[
    NewsFeedScreen(),
    _PlaceholderPage(icon: Icons.people, label: 'Friends'),
    _PlaceholderPage(icon: Icons.ondemand_video, label: 'Videos'),
    NotificationScreen(), // STEP 5: replaces Center(child: Text(...)).
    ProfileScreen(), // LAB 3A: was the Menu placeholder.
  ];

  // ENHANCEMENT 2: one title per tab. The first is the app name, so the
  // Home tab shows the brand and other tabs show their own name.
  static const List<String> _titles = <String>[
    AppStrings.appName,
    'Friends',
    'Videos',
    'Notifications',
    AppProfile.name, // LAB 3A: Profile tab shows your name.
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          // ENHANCEMENT 2: dynamic AppBar title, picked by selected tab.
          _titles[_selectedIndex],
          style: TextStyle(
            color: AppColors.facebookBlue,
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        // ENHANCEMENT 3: with 4+ items Flutter needs type: fixed,
        // otherwise the bar shifts and hides the unselected colors.
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video),
            label: 'Videos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          // LAB 3A: Profile replaces Menu.
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.facebookBlue,
        unselectedItemColor: AppColors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

// ENHANCEMENT 3: simple "coming soon" page for the new tabs.
class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 64.sp, color: AppColors.grey),
          SizedBox(height: 8.h),
          Text(
            '$label (coming soon)',
            style: TextStyle(fontSize: 16.sp, color: AppColors.grey),
          ),
        ],
      ),
    );
  }
}
