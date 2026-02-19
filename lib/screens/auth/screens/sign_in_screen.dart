import 'package:flutter/material.dart';
import 'package:flutter_playground/screens/auth/screens/sign_up_screen.dart';
import 'package:flutter_playground/screens/home/screens/home_screen.dart';
import 'package:flutter_playground/services/user_services.dart';
import 'package:flutter_playground/widgets/close_keyboard_on_unfocus.dart';
import 'package:flutter_playground/widgets/form_submit_button.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  static const routeName = "/sign_in";
  static void Function(BuildContext context) go = (context) =>
      context.go(routeName);
  static void Function(BuildContext context) push = (context) =>
      context.push(routeName);

  @override
  State<StatefulWidget> createState() => _SignInScreen();
}

class _SignInScreen extends State<SignInScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  Future<void> onSubmit() async {
    if (formKey.currentState!.validate()) {
      try {
        await UserServices().signIn(
          email: emailController.text,
          password: emailController.text,
        );

        formKey.currentState!.reset();

        if (mounted) {
          HomeScreen.go(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Welome")));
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
    final isLoading = context.select<UserServices, bool>((p) => p.isLoading);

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
                    "Sign In",
                    style: Theme.of(context).textTheme.headlineMedium,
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
                    child: FormSubmitButton(
                      isLoading: isLoading,
                      onSubmit: onSubmit,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      SignUpScreen.go(context);
                    },
                    child: Text("Dont have an account yet? Sign up instead"),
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
