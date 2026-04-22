import 'package:flutter/material.dart';
import 'package:modelhandling/screen/Chat_Screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Supabase.initialize(
      url: "https://fecuyclthxubtsjaobrw.supabase.co",
      anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZlY3V5Y2x0aHh1YnRzamFvYnJ3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQzODM4MzQsImV4cCI6MjA4OTk1OTgzNH0.lL7XdEt8RZVo7maL0534f8ENQ01K167JuEB35qQypp8",
    );
    print('✅ Supabase initialized successfully');
  } catch (e) {
    print('❌ Supabase initialization failed: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
      home: const ChatPage(username: 'Deon josef Pineda'),
    );
  }
} 