import 'package:flutter/material.dart';
import 'package:todo_list_app/utils/color_constants.dart';

class ReusableButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final IconData? icon;
  final double height;
  final Color backgroundColor;
  final TextStyle? textStyle;

  const ReusableButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.icon,
    this.height = 56,
    this.backgroundColor = ColorConstants.buttonColor,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 6,
          shadowColor: backgroundColor.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: textStyle),
            if (icon != null) ...[
              const SizedBox(width: 10),
              Icon(icon, color: ColorConstants.whiteColor),
            ],
          ],
        ),
      ),
    );
  }
}
