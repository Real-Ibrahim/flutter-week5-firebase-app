import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dummy/Widgets/round_button.dart';
import 'package:firebase_dummy/ui/auth/verify_code.dart';
import 'package:firebase_dummy/utils/utilities.dart';
import 'package:flutter/material.dart';

class LoginPhoneScreen extends StatefulWidget {
  const LoginPhoneScreen({super.key});

  @override
  State<LoginPhoneScreen> createState() => _LoginPhoneScreenState();
}

class _LoginPhoneScreenState extends State<LoginPhoneScreen> {
  bool loading = false;
  final phoneNumberController = TextEditingController();
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login with Phone'),
        centerTitle: true,
        backgroundColor: Colors.red,
        automaticallyImplyLeading: false,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        child: Column(
          children: [
            SizedBox(height: 20),
            TextFormField(
              keyboardType: TextInputType.phone,
              cursorColor: Colors.black,
              controller: phoneNumberController,
              decoration: InputDecoration(
                labelText: 'e.g. +921232342422',
                
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.green),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.red),
                ),
              ),
            ),

            SizedBox(height: 20),

            RoundButton(
              title: 'Login',
              loading: loading,
              onPressed: () {
                setState(() {
                  loading = true;
                });

                auth.verifyPhoneNumber(
                  phoneNumber: phoneNumberController.text,
                  verificationCompleted: (_) {
                    setState(() {
                      loading = false;
                    });
                  },
                  verificationFailed: (e) {
                    Utilities().toastMsg(e.toString());
                    setState(() {
                      loading = false;
                    });
                  },
                  codeSent: (String verficationId, int? token) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            VerifyCodeScreen(v_id: verficationId),
                      ),
                    );
                    setState(() {
                      loading = false;
                    });
                  },
                  codeAutoRetrievalTimeout: (e) {
                    Utilities().toastMsg(e.toString());
                    setState(() {
                      loading = false;
                    });
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
