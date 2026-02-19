import 'package:flutter/material.dart';

class CloseKeyboardOnUnfocus extends StatelessWidget {
  const CloseKeyboardOnUnfocus({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusScope.of(context).unfocus(),
      child: child,
    );
  }
}
