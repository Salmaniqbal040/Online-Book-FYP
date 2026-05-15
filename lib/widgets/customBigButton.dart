import 'package:flutter/material.dart';

import '../utils/constants.dart';

class CustomBigButton extends StatelessWidget {
  const CustomBigButton({super.key, required this.text,this.onTap});

  final String text;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
            color: AppColors.NEWOFF, borderRadius: BorderRadius.circular(4)),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
                color: AppColors.BUTTON_TEXT,
                fontFamily: AppFonts.INTER_REGULAR,
                fontSize: 17),
          ),
        ),
      ),
    );
  }
}
