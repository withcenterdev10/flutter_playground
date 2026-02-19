import 'package:flutter/material.dart';
import 'package:flutter_playground/screens/auth/screens/sign_in_screen.dart';
import 'package:flutter_playground/screens/auth/screens/sign_up_screen.dart';
import 'package:flutter_playground/screens/home/screens/home_screen.dart';
import 'package:go_router/go_router.dart';

final goRouter = GoRouter(
  initialLocation: HomeScreen.routeName,
  routes: [
    GoRoute(
      path: HomeScreen.routeName,
      builder: (BuildContext context, GoRouterState state) =>
          const HomeScreen(),
    ),
    GoRoute(
      path: SignInScreen.routeName,
      builder: (BuildContext context, GoRouterState state) =>
          const SignInScreen(),
    ),
    GoRoute(
      path: SignUpScreen.routeName,
      builder: (BuildContext context, GoRouterState state) =>
          const SignUpScreen(),
    ),
  ],
);
