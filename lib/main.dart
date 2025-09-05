
import 'package:feature_discovery/feature_discovery.dart';
import 'package:flashcard/providers/QAprovider.dart';
import 'package:flashcard/screens/HomePage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
      ChangeNotifierProvider(
        create: (context) => QAprovider(),
        child: FlashcardApp(),
      )
     );
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: QAScreen(),
    );
  }
}