import 'package:flutter/material.dart';

// Values used in many places: colors, app text, and profile data.

class AppStrings {
  AppStrings._();

  static const String appName = 'Tambay';
}

// LAB 3A, ENHANCEMENTS 1 and 2: the profile data lives in ONE place.
// Change the values here and the AppBar title and Profile screen
// update together.
class AppProfile {
  AppProfile._();

  // Enhancement 1: profile name.
  static const String name = 'James Manuel';

  // Enhancement 2: number of followers and following (shown as text).
  static const String followers = '1.2K';
  static const String following = '348';

  // Profile picture (asset). Any path works: an asset path like this one
  // or a link starting with http(s). Empty means a person icon is shown.
  static const String avatar = 'assets/images/profile.jpg';

  // Cover photo (network image). If it cannot load (no internet) or the
  // value is empty, a plain colored box is shown instead.
  static const String cover = 'https://picsum.photos/id/1018/800/400';
}

// Colors (Lab 2A palette, names unchanged so no screen breaks).
class AppColors {
  AppColors._();

  static const Color facebookBlue = Color(0xFF7C3AED);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Color(0xFF7A7690);
  static const Color lightGrey = Color(0xFFF1ECFE);
  static const Color background = Color(0xFFF6F3FF);
}
