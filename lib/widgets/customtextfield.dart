import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/constants.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.svgPicture,
    this.controller, this.line,
  });

  final String hintText;
  final int? line;
  final bool isPassword;
  final SvgPicture? svgPicture;
  final TextEditingController? controller;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  /// local state for password visibility
  late bool _isPasswordHidden;

  @override
  void initState() {
    super.initState();
    _isPasswordHidden = widget.isPassword; // true only for password fields
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: widget.line??1,
      cursorColor: AppColors.BLACK,
      style: TextStyle(
        color: AppColors.BLACK,
        fontSize: 17,
        fontFamily: AppFonts.INTER_REGULAR,
      ),
      controller: widget.controller,
      obscureText: widget.isPassword ? _isPasswordHidden : false,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(
          color: AppColors.BLACK.withOpacity(.50),
          fontSize: 17,
          fontFamily: AppFonts.INTER_REGULAR,
        ),
        prefixIcon: widget.svgPicture,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: AppColors.GREY, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: AppColors.GREY, width: 1),
        ),

        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _isPasswordHidden = !_isPasswordHidden;
                  });
                },
                icon: _isPasswordHidden
                    ? Icon(Icons.visibility_off)
                    : Icon(Icons.visibility),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
