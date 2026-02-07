import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/user/authentication/sign_in_page.dart';
import 'package:groccery_app/user/on_bording/bottom_nav/main_screen.dart';
import 'package:groccery_app/user/on_bording/on_boarding.dart';
import 'package:groccery_app/user/providers/auth_provider.dart';

class AuthLayout extends ConsumerStatefulWidget {
  const AuthLayout({super.key});

  @override
  ConsumerState<AuthLayout> createState() => _AuthLayoutState();
}

class _AuthLayoutState extends ConsumerState<AuthLayout> {
  bool onboardingFinished = false;
  void finishOnboarding() {
    setState(() {
      onboardingFinished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    return authState.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, stack) => Scaffold(
        body: Center(child: Text("Error: $err")),
      ),
      data: (user) {
        if (user != null) {
          return const MainScreen();
        }
        if (!onboardingFinished) {
          return OnBoarding(onFinish: finishOnboarding);
        }
        return const SignUpPage();
      },
    );
  }
}
