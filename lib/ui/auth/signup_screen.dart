import 'package:email_validator/email_validator.dart';
import 'package:firebase_dummy/Widgets/round_button.dart';
import 'package:firebase_dummy/utils/utilities.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool loading = false;

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  void isSignUp() {
    setState(() {
      loading = true;
    });
    _auth
        .createUserWithEmailAndPassword(
          email: emailController.text.toString(),
          password: passwordController.text.toString(),
        )
        .then((value) {
          setState(() {
            loading = false;
          });
        })
        .onError((error, stackTrace) {
          Utilities().toastMsg(error.toString());
          setState(() {
            loading = true;
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SignUp Screen'),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Form(
              key: _formKey,

              child: Column(
                children: [
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'Email',
                      helperText: 'Enter Email e.g joe@gmail.com',
                      prefixIcon: Icon(Icons.email_outlined),
                      prefixIconColor: Colors.red,
                    ),

                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Enter Email';
                      }

                      if (!EmailValidator.validate(value)) {
                        return 'Enter a valid email (e.g., user@gmail.com)';
                      }
                      return null;
                    },
                  ),

                  TextFormField(
                    controller: passwordController,

                    obscureText: true,
                    obscuringCharacter: '*',
                    decoration: InputDecoration(
                      hintText: 'Password',
                      helperText: 'Password must be at least 6 characters',
                      prefixIcon: Icon(Icons.password_outlined),
                      prefixIconColor: Colors.red,
                    ),

                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Enter Passsword';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            SizedBox(height: 20),
            RoundButton(
              title: 'SignUp',
              loading: loading,
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  isSignUp();
                }
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
