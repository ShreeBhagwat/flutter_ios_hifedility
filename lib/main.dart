import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'ui_mode/ui_mode_controller.dart';
import 'screens/todo_list_screen.dart';

void main() {
  runApp(const TodoFlowApp());
}

class TodoFlowApp extends StatefulWidget {
  const TodoFlowApp({super.key});

  @override
  State<TodoFlowApp> createState() => _TodoFlowAppState();
}

class _TodoFlowAppState extends State<TodoFlowApp> {
  @override
  void initState() {
    super.initState();
    UiModeController.instance.addListener(_onModeChanged);
  }

  @override
  void dispose() {
    UiModeController.instance.removeListener(_onModeChanged);
    super.dispose();
  }

  void _onModeChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    if (ios) {
      return CupertinoApp(
        title: 'TodoFlow Demo',
        debugShowCheckedModeBanner: false,
        theme: const CupertinoThemeData(
          primaryColor: CupertinoColors.activeBlue,
          brightness: Brightness.light,
        ),
        home: const TodoListScreen(),
      );
    }

    return MaterialApp(
      title: 'TodoFlow Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const TodoListScreen(),
    );
  }
}
