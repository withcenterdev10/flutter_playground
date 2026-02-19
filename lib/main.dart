import 'package:flutter/material.dart';
import 'package:flutter_playground/router.dart';
import 'package:flutter_playground/services/user_services.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const url = String.fromEnvironment('SUPABASE_HOST');
const anonKey = String.fromEnvironment('ANON_KEY');

Future<void> main() async {
  await Supabase.initialize(url: url, anonKey: anonKey);
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserServices())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: goRouter);
  }
}
