import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/admin/bottom_nav_bar.dart';
import 'package:groccery_app/user/authentication/login_page.dart';
import 'package:groccery_app/user/on_bording/bottom_nav/main_screen.dart';
import 'package:groccery_app/user/on_bording/on_boarding.dart';
import 'package:groccery_app/user/on_bording/splash_screen.dart';
import 'package:groccery_app/user/providers/auth_provider.dart';
import 'package:groccery_app/user/providers/user_role_provider.dart';

class AuthLayout extends ConsumerStatefulWidget {
  const AuthLayout({super.key});

  @override
  ConsumerState<AuthLayout> createState() => _AuthLayoutState();
}

class _AuthLayoutState extends ConsumerState<AuthLayout> {
  bool onboardingFinished = false;
  bool showSplash = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          showSplash = false;
        });
      }
    });
  }

  void finishOnboarding() {
    setState(() {
      onboardingFinished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showSplash) {
      return const SplashScreen();
    }

    final authState = ref.watch(authStateProvider);

    return authState.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        body: Center(child: Text("Error: $err")),
      ),
      data: (user) {
        if (user != null) {
          final roleAsync = ref.watch(userRoleProvider);

          return roleAsync.when(
            loading: () => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
            error: (_, __) => const MainScreen(),
            data: (role) {
              if (role == "admin") {
                return const BottomNavBar();
              }
              return const MainScreen();
            },
          );
        }

        if (!onboardingFinished) {
          return OnBoarding(onFinish: finishOnboarding);
        }

        return LoginPage();
      },
    );
  }
}
