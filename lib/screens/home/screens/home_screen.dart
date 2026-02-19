import 'package:flutter/material.dart';
import 'package:flutter_playground/screens/home/widgets/home_screen_drawer.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = "/";
  static void Function(BuildContext context) go = (context) =>
      context.go(routeName);
  static void Function(BuildContext context) push = (context) =>
      context.push(routeName);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(child: Text("Home")),
      endDrawer: HomeScreenDrawer(),
    );
  }
}
