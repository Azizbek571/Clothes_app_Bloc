import 'package:clothes_app_bloc/common/widgets/button/basic_app_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class EnterPasswordPage extends StatelessWidget {
  const EnterPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _signinText(context),
            SizedBox(
              height: 20,
            ),
            _passwordField(context),
            SizedBox(height: 20),
            _continueButton(),
            SizedBox(height: 20),

            _forgotPassword(context)
          ],
        ),
      ),
    );
  }

  Widget _signinText(BuildContext context) {
    return Text(
      "Sign in",
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _passwordField(BuildContext context) {
    return TextField(
      decoration: InputDecoration(hintText: 'Enter password'),
    );
  }

  Widget _continueButton() {
    return BasicAppButton(onPressed: () {}, title: 'Continue');
  }


  Widget _forgotPassword(BuildContext context){
    return RichText(text: TextSpan( 
      children: [
        TextSpan(text: "Forgot password?"),
        TextSpan(text: "Reset",
        recognizer:  TapGestureRecognizer()..onTap = (){
          
        } ,
        style: TextStyle(fontWeight: FontWeight.bold))
      ]
    ));
  }
}
