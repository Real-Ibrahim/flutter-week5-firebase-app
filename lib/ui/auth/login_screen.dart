import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dummy/Widgets/round_button.dart';
import 'package:firebase_dummy/ui/auth/login_with_phone.dart';
import 'package:firebase_dummy/ui/auth/signup_screen.dart';
import 'package:firebase_dummy/ui/posts/post_screen.dart';
import 'package:firebase_dummy/utils/utilities.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool loading = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  void login() {

    setState(() {
      loading = true;
    });
    _auth
        .signInWithEmailAndPassword(
          email: emailController.text.toString(),
          password: passwordController.text.toString(),
        )
        .then((value) {
          Utilities().toastMsg(value.user!.email.toString());
          Navigator.push(context, MaterialPageRoute(builder: (context)=> PostScreen()));
          setState(() {
            loading = false;
          });
        })
        .onError((error, stackTrace) {
          Utilities().toastMsg(error.toString());

          setState(() {
            loading = false;
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didpop, dynamic result) {
        if (!didpop) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Login Screen'),
          centerTitle: true,
          backgroundColor: Colors.red,
          automaticallyImplyLeading: false,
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
                title: 'Login',
                loading: loading,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    login();
                  }
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Don\'t have an account?'),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpScreen()),
                      );
                    },
                    child: Text(
                      'SignUp',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20,),

              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPhoneScreen()));
                },
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: Colors.red,
                    )
                  ),
                  child: Center(
                    child: Text('Login with phone number' , style: TextStyle(fontSize: 20),),
                
                
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
