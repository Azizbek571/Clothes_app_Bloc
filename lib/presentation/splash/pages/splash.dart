import 'package:clothes_app_bloc/core/configs/assets/app_vectors.dart';
import 'package:clothes_app_bloc/core/configs/theme/app_colors.dart';
import 'package:clothes_app_bloc/presentation/auth/pages/sign_in.dart';
import 'package:clothes_app_bloc/presentation/splash/bloc/splash_cubit.dart';
import 'package:clothes_app_bloc/presentation/splash/bloc/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is UnAuthenticated) {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => SignInPage()));
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Center(
              child:
                  // Text("data")
                  SvgPicture.asset(AppVectors.appLogo)),
        ),
      ),
    );
  }
}
