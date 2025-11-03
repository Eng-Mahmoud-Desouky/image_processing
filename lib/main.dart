import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_processing/features/image_editor/presentation/screens/editor_screen.dart';

/// Main entry point of the application.
/// Wraps the app with ProviderScope for Riverpod state management.
void main() {
  runApp(const ProviderScope(child: MyApp()));
}

/// Root widget of the application.
/// Sets up the MaterialApp with theme and initial route.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Processing App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 2),
      ),
      home: const EditorScreen(),
    );
  }
}
