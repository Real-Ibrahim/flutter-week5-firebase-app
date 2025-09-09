import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dummy/Widgets/round_button.dart';
import 'package:firebase_dummy/ui/posts/post_screen.dart';
import 'package:firebase_dummy/utils/utilities.dart';
import 'package:flutter/material.dart';

class VerifyCodeScreen extends StatefulWidget {
  final String v_id;
  const VerifyCodeScreen({super.key, required this.v_id});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  bool loading = false;
  final verifyCodeController = TextEditingController();
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Verify Phone number'),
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
              controller: verifyCodeController,
              decoration: InputDecoration(
                labelText: '6-digit Code',
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.green),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.green),
                ),
              ),
            ),

            SizedBox(height: 20),

            RoundButton(
              title: 'Verify',
              loading: loading,
              onPressed: () async{

                setState(() {
                  loading = true;
                });
                final credential = PhoneAuthProvider.credential(
                  verificationId: widget.v_id,
                  smsCode: verifyCodeController.text.toString(),
                );

                try{

                  setState(() {
                    loading = false;
                  });
                    await auth.signInWithCredential(credential);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PostScreen()));

                }
                catch(e){

                      setState(() {
                        loading = false;
                      });
                      Utilities().toastMsg(e.toString());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
