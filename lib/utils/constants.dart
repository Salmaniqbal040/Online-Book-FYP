// ignore_for_file: constant_identifier_names

import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/animation.dart';

import '../models/user_model.dart';

class AppFonts {
  static const INTER_REGULAR = 'assets/fonts/Inter-Regular.ttf';
  static const INTER_Medium = 'assets/fonts/Inter-Medium.ttf';
  static const INTER_SEMIBOLD = 'assets/fonts/Inter-SemiBold.ttf';
  static const INTER_BOLD = 'assets/fonts/Inter-Bold.ttf';
}

class AppColors {
  static const WHITE = Color(0xffFFFFFF);

  //static const WHITE = Color(0xff0F222D);

  static const LIGHT_BROWN = Color(0xffDB4437);
  static const GREY = Color(0xffDDDDDD);
  static const BLACK = Color(0xff000000);
  static const BROWN = Color(0xffB7343D);
  static const OFFWHITE = Color(0xffF8F8F8);
  static const LIGHT_GREY = Color(0xff666666);

  /////////****New colors*****//////

  static const BACKGROUNDCOLOR = Color(0xff0F222D);
  static const NEWOFF = Color(0xffF5E6C8);
  static const CREAM = Color(0xffD8CFC4);
  static const DEEP_BLUE = Color(0xff1C3642);
  static const BUTTON_TEXT = Color(0xff0F2430);
  static const LIGHT_GREY_N = Color(0xff8FA3AD);
}

class AppAssets {
  static const MAIN_LOGO = 'assets/images/png/mainlogo.png';

  static const NOTAT_LOGO = 'assets/images/png/notat_logo.png';
  static const NOTAT_RED_LOGO = 'assets/images/png/natat_re_logo.png';

  /////////////******LOGIN SCREEN***********//////////////////

  static const PEN_LOGO = 'assets/images/png/pen_logo.png';
  static const GOOGLE_ICON = 'assets/images/svg/google_icon.svg';
  static const EMAIL_ICON = 'assets/images/svg/email_icon.svg';
  static const PASSWORD_ICON = 'assets/images/svg/pass_icon.svg';
  static const LOCK_ICON = 'assets/images/svg/lock_icon.svg';
  static const USER_ICON = 'assets/images/svg/user_icon.svg';
  static const MENU_ICON = 'assets/images/svg/menu_icon.svg';
  static const SEARCH_ICON = 'assets/images/svg/search_icon.svg';

  ///*********NavigationScreen*******////////////
  static const SELECTED_HOME_ICON = 'assets/images/svg/selected_home_icon.svg';
  static const UNSELECTED_HOME_ICON =
      'assets/images/svg/unselected_home_icon.svg';
  static const SELECTED_HEART_ICON = 'assets/images/svg/selected_hart_icon.svg';
  static const UNSELECTED_HEART_ICON =
      'assets/images/svg/unselected_heart_icon.svg';
  static const SELECTED_CHART_ICON = 'assets/images/svg/selected_cart_icon.svg';
  static const UNSELECTED_CHART_ICON =
      'assets/images/svg/unselected_cart_icon.svg';
  static const SELECTED_PROFILE_ICON =
      'assets/images/svg/selected_profile_icon.svg';
  static const UNSELECTED_PROFILE_ICON =
      'assets/images/svg/unselected_profile_icon.svg';
  static const SELECTED_ORDER_ICON =
      'assets/images/png/order_history_colored.png';
  static const UNSELECTED_ORDER_ICON = 'assets/images/png/order_history.png';

  static const IMAGE = 'assets/images/png/image.png';
  static const UNI_LOGO = 'assets/images/svg/uni_logo.svg';
  static const MORE_ARROW = 'assets/images/svg/more_arrow.svg';
  static const BACK_IMAGE = 'assets/images/png/back_image.png';
  static const BOOK_IMAGE = 'assets/images/png/nbook_image.png';
  static const DELETE_ICON = 'assets/images/svg/delete_icon.svg';
  static const CART_BIG_ICON = 'assets/images/svg/cart_big_icon.svg';
  static const HEART_ICON = 'assets/images/svg/heart_icon.svg';
  static const EMOJI = 'assets/images/png/emoji.png';
  static const BATCH_IMAGE = 'assets/images/png/batch_image.png';
  static const CROSS_ICON = 'assets/images/svg/cross_icon.svg';
  static const BACK_ICON = 'assets/images/png/back_icon.png';
  static const ARROW_DOWN_ICON = 'assets/images/svg/arrow_down_icon.svg';
  static const CARD_ICON = 'assets/images/svg/card_icon.svg';
  static const UPPER_ARROW = 'assets/images/svg/upper_arrow_icon.svg';
  static const PLACE_ORDER = 'assets/images/svg/order_place.svg';

  static const HOME_SELECTED = 'assets/images/svg/home_sel.svg';
  static const HOME_UNSELECTED = 'assets/images/svg/home_unsel.svg';
  static const CART_SELECTED = 'assets/images/svg/cart_sel.svg';
  static const CART_UNSELECTED = 'assets/images/svg/cart_unsel.svg';
  static const FAV_SELECTED = 'assets/images/svg/fav_sel.svg';
  static const FAV_UNSELECTED = 'assets/images/svg/fav_unsel.svg';
  static const PRO_SELECTED = 'assets/images/svg/pro_sel.svg';
  static const PRO_UNSELECTED = 'assets/images/svg/pro_unsel.svg';
  static const EMPTY_CART = 'assets/images/svg/empty.svg';
  static const LOGO_NEW = 'assets/images/svg/logonew.svg';

  static const HOMETAB = 'assets/images/svg/drawer.svg';
  static const ARROW_LEFT_ICON = 'assets/images/png/short_left.png';
  static const UNI = 'assets/images/png/uni.png';
}

class AppString {
  static const LOGIN_WITH_GOOGLE = 'Login with Google';
  static const DONOTACCOUNT = 'Don’t have an account?';
}

class GenerateID {
  String generateFirestoreId() {
    return FirebaseFirestore.instance.collection('temp').doc().id;
  }
}
UserModel user = UserModel();
Future<void> loadUser(String userId) async {
  final doc = await FirebaseFirestore.instance
      .collection(UserModel.tabelName)
      .doc(userId)
      .get();

  user = UserModel.fromJson(doc.data()!);
}
