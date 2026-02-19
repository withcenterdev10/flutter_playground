import 'package:flutter/material.dart';
import 'package:flutter_playground/screens/auth/screens/sign_in_screen.dart';

class HomeScreenDrawer extends StatelessWidget {
  const HomeScreenDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisSize: .min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.centerLeft,
            child: const Text("HeaderLogo"),
          ),
          const Divider(height: 1),
          ListTile(title: Text('Profile'), leading: Icon(Icons.settings)),
          const Spacer(),
          SafeArea(
            child: ListTile(
              onTap: () => SignInScreen.go(context),
              title: Text("Logout"),
              leading: Icon(Icons.logout),
            ),
          ),
        ],
      ),
    );
  }
}
