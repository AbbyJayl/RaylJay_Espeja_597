import 'package:flutter/material.dart';
import 'package:modelhandler/screen/chat_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://rjcrxoaumobtsqpczjey.supabase.co', 
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJqY3J4b2F1bW9idHNxcGN6amV5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4OTU5MjYsImV4cCI6MjA4NzQ3MTkyNn0.2gaBE3fI50Sx-y1FvgVyXLfo6PT0lCmqDQ9ZnTOWC-4');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  ChatPage(username: 'Jayl',)
    );
  }
}
