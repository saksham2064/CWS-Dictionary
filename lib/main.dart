
import 'package:dictionary/views/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/dictionary_controller.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DictionaryController(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainScreen(),
      ),
    ),
  );
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CWS Dictionary")),
     
      body: SplashScreen(),
    );
  }
}
