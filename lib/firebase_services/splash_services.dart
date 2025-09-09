import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dummy/ui/posts/post_screen.dart';
import 'package:flutter/material.dart';
import '../ui/auth/login_screen.dart';


class SplashServices{
  void isLogin(BuildContext context)
  {

    final _auth = FirebaseAuth.instance;

    final user = _auth.currentUser;

    if( user != null)
    {
      Timer(Duration(seconds: 3) , () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => PostScreen()))
    );
    }

    else{
      Timer(Duration(seconds: 3) , () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()))
    );
    }

    
  }

}
