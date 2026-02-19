import 'package:flutter/material.dart';

class FormSubmitButton extends StatelessWidget {
  const FormSubmitButton({
    super.key,
    required this.onSubmit,
    required this.isLoading,
  });

  final void Function() onSubmit;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onSubmit,
      child: isLoading
          ? Row(
              mainAxisAlignment: .center,
              spacing: 6,
              children: [
                const SizedBox(
                  height: 15,
                  width: 15,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                Text("Submitting..."),
              ],
            )
          : Text("Submit"),
    );
  }
}
