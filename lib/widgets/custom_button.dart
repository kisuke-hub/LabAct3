import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// LAB 3A (NEW FILE): one reusable button with 3 looks:
//   buttonType: 'elevated' (default), 'outlined', or 'text'.
// Used on the Profile screen for "Follow" and "Message".
// Written as a StatelessWidget with final fields (simpler and safer
// than the portal version, which changed its own fields in build()).

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    this.backgroundColor = AppColors.lightGrey,
    required this.onPressed,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor; // border color (outlined only)
  final Color backgroundColor; // fill color (elevated only)
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Same padding and rounded shape for every type.
    final padding = EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.r),
    );
    final label = CustomText(
      text: buttonName,
      fontSize: 12,
      color: fontColor,
    );

    switch (buttonType.toLowerCase()) {
      case 'outlined':
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            shape: shape,
            side: BorderSide(color: outlineColor),
          ),
          child: label,
        );
      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(padding: padding, shape: shape),
          child: label,
        );
      default:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            padding: padding,
            shape: shape,
            backgroundColor: backgroundColor,
            elevation: 0,
          ),
          child: label,
        );
    }
  }
}
