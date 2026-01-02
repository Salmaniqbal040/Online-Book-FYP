
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'constants.dart';

//**************************************************
class BaseController //**************************************************
    {

  final BuildContext? _context;
  BuildContext? _dialogContext;
  Function? onStateChange;
  static bool isAlreadyShow = false;
  final String loadingText;

  //**************************************************
  BaseController(this._context, this.onStateChange,
      [this.loadingText = "Loading..."]);

  //**************************************************

  //**************************************************
  void dismissKeyBoard()
  //**************************************************
  {
    // FocusScope.of(_context).requestFocus(FocusNode());
  }

  //**************************************************
  void showProgress([String? text])
  //**************************************************
  {
    if (isAlreadyShow) {
      return;
    }
    isAlreadyShow = true;
    showDialog(
        context: _context!,
        barrierDismissible: false,
        builder: (context) {
          _dialogContext = context;
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: AlertDialog(
                contentPadding: EdgeInsets.zero,
                backgroundColor: const Color(0xff6F6F6F),
                elevation: 0,
                titlePadding: const EdgeInsets.symmetric(vertical: 15),
                insetPadding: EdgeInsets.zero,
                buttonPadding: EdgeInsets.zero,
                title: Theme(
                  data: ThemeData.dark(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        const NativeProgress(),
                        const SizedBox(height: 10),
                        Text(text ?? loadingText,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.WHITE))
                      ],
                    ),
                  ),
                )),
          );
        });
  }

  //**************************************************
  void hideProgress()
  //**************************************************
  {
    try {
      if (BaseController.isAlreadyShow) {
        BaseController.isAlreadyShow = false;
        Navigator.pop(Get.context!);
      }
      //if (_dialogContext != null) Navigator.pop(_dialogContext!);
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}

class NativeProgress extends StatelessWidget {
  const NativeProgress({super.key,});



  @override
  Widget build(BuildContext context) {
    return const Center(
        child: SizedBox(
            height: 30,
            width: 30,
            child: CircularProgressIndicator(
                color:  AppColors.WHITE
            )));
  }

}
