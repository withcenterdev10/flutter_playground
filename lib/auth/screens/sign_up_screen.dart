import 'package:flutter/material.dart';
import 'package:flutter_playground/shared_widgets/close_keyboard_on_unfocus.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SignInScreen();
}

class _SignInScreen extends State<SignInScreen> {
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

  void onSubmit() {
    if (formKey.currentState!.validate()) {
      print("Sign in: ${emailController.text}");
      print("Sign in: ${passwordController.text}");
      print("Sign in: ${nameController.text}");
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
                    "Name",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(label: Text("Name")),
                    validator: (value) {
                      return (value != null && value.isEmpty)
                          ? 'Name is required'
                          : null;
                    },
                  ),
                  Text(
                    "Sign Up",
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
                    child: ElevatedButton(
                      onPressed: onSubmit,
                      child: Text("Submit"),
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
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
