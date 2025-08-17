import 'package:clothes_app_bloc/common/helper/navigator/app_navigator.dart';
import 'package:clothes_app_bloc/common/widgets/button/basic_app_button.dart';
import 'package:clothes_app_bloc/presentation/auth/pages/enter_password.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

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
            _emailField(context),
            SizedBox(height: 20),
            _continueButton(context),
            SizedBox(height: 20),
            _createAccount(context)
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

  Widget _emailField(BuildContext context) {
    return TextField(
      decoration: InputDecoration(hintText: 'Enter email'),
    );
  }

  Widget _continueButton( context) {
    return BasicAppButton(
        onPressed: () {
          AppNavigator.pushReplacement(context, EnterPasswordPage());
        },
        title: 'Continue');
  }

  Widget _createAccount(BuildContext context) {
    return RichText(
        text: TextSpan(children: [
      TextSpan(text: "Don't you have an account?"),
      TextSpan(
          text: "Create one",
          recognizer: TapGestureRecognizer()..onTap = () {},
          style: TextStyle(fontWeight: FontWeight.bold))
    ]));
  }
}
