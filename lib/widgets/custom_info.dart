import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

// LAB 3A: this file was notification.dart. The class was renamed from
// Notification to CustomInformation. Because the name is no longer the
// same as Flutter's own Notification class, the "as notif" prefix is
// not needed anymore.
//
// One reusable info row: a picture or icon, a name, a second line, and
// a description. It is used by:
//   - NotificationScreen (picture + "Posted: ..." line)
//   - The About tab on the Profile screen (icon + plain line)

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl, // asset path OR network link; empty -> person icon
    this.icon, // if given, shown instead of the picture
    this.postPrefix = 'Posted: ', // About tab passes '' for a plain line
    this.showMenu = true, // About tab hides the "..." button
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;
  final String postPrefix;
  final bool showMenu;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          // ENHANCEMENT 1: icon if given, otherwise an image that works
          // with asset or network paths and falls back to a person icon.
          icon ?? AppAvatar(source: imageUrl, radius: 25.r),
          SizedBox(width: 10.w),
          // Expanded lets long descriptions wrap instead of overflowing.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // CustomText already applies .sp, so plain numbers here.
                CustomText(
                  text: name,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(text: '$postPrefix$post', fontSize: 13),
                CustomText(
                  text: description,
                  fontSize: 12,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
          if (showMenu) const Icon(Icons.more_horiz, color: AppColors.grey),
        ],
      ),
    );
  }
}
