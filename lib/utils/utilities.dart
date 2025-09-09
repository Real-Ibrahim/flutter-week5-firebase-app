import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
class Utilities {

 void toastMsg(String msg){

  Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0
    );
 }

}
