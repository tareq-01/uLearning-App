import 'package:flutter/material.dart';
import 'package:ulearning_app/core/cosntants/router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
void main() {
  runApp(
    // Adding ProviderScope enables Riverpod for the entire project
     ProviderScope(child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
debugShowCheckedModeBanner: false,
routerConfig: router,

    );
  }
}