import 'package:flutter/material.dart';
import 'package:flutter_playground/screens/auth/screens/sign_in_screen.dart';
import 'package:flutter_playground/screens/home/screens/home_screen.dart';
import 'package:flutter_playground/services/user_services.dart';
import 'package:flutter_playground/widgets/close_keyboard_on_unfocus.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const routeName = "/sign_up";
  static void Function(BuildContext context) go = (context) =>
      context.go(routeName);
  static void Function(BuildContext context) push = (context) =>
      context.push(routeName);

  @override
  State<StatefulWidget> createState() => _SignInScreen();
}

class _SignInScreen extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  @override
  dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
  }

  void onSubmit() async {
    if (formKey.currentState!.validate()) {
      try {
        await UserServices().signUp(
          email: emailController.text,
          password: passwordController.text,
          name: nameController.text,
        );

        formKey.currentState!.reset();

        if (mounted) {
          HomeScreen.go(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Sign up success")));
        }
      } catch (err) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(err.toString())));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return CloseKeyboardOnUnfocus(
      child: Scaffold(
        body: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: SingleChildScrollView(
              keyboardDismissBehavior: .onDrag,
              child: Column(
                mainAxisSize: .min,
                spacing: 6,
                children: [
                  const SizedBox(height: 50),
                  Text(
                    "Sign Up",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),

                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(label: Text("Name")),
                    validator: (value) {
                      return (value != null && value.isEmpty)
                          ? 'Name is required'
                          : null;
                    },
                  ),

                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(label: Text("Email")),
                    validator: (value) {
                      return (value != null && value.isEmpty)
                          ? 'Email is required'
                          : null;
                    },
                  ),
                  TextFormField(
                    obscureText: true,
                    controller: passwordController,
                    decoration: InputDecoration(label: Text("Password")),
                    validator: (value) {
                      return (value != null && value.isEmpty)
                          ? 'Password is required'
                          : null;
                    },
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onSubmit,
                      child: Text("Submit"),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      SignInScreen.go(context);
                    },
                    child: Text("Already have an account? Sign in instead"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
