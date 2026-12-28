import 'package:flutter/material.dart';

// de momento solo sale el nombre
class NakamaApp extends StatelessWidget {
  const NakamaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nakama',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF17375A)),
      home: const Scaffold(body: Center(child: Text('Nakama'))),
    );
  }
}
