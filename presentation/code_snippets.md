# Code Snippets Reference — For Copy/Paste into Slides

All code from the TodoFlow Demo app, organized by topic.

---

## 1. Project Structure

```
lib/
├── main.dart                          ← Root app with mode switching
├── ui_mode/
│   └── ui_mode_controller.dart        ← Global state (ValueNotifier)
├── models/
│   └── todo.dart                      ← Todo model + in-memory store
├── widgets/
│   └── mode_toggle.dart               ← Floating iOS/Android pill
└── screens/
    ├── todo_list_screen.dart           ← Main list + tab scaffold
    ├── add_todo_screen.dart            ← Add form (Material vs Cupertino)
    ├── todo_details_screen.dart        ← Detail view with delete
    ├── settings_screen.dart            ← Toggle + comparison table
    ├── dialog_demo_screen.dart         ← Alert, action sheet, modal
    └── navigation_demo_screen.dart     ← Push, modal, nested nav
```

---

## 2. UI Mode Controller (Full)

```dart
import 'package:flutter/foundation.dart';

class UiModeController extends ChangeNotifier {
  static final UiModeController instance = UiModeController._();
  UiModeController._();

  bool _iosMode = false;

  bool get iosMode => _iosMode;

  set iosMode(bool value) {
    if (_iosMode != value) {
      _iosMode = value;
      notifyListeners();
    }
  }

  void toggle() => iosMode = !_iosMode;
}
```

---

## 3. Root App — MaterialApp vs CupertinoApp

```dart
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
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      useMaterial3: true,
    ),
    home: const TodoListScreen(),
  );
}
```

---

## 4. Navigation — AppBar vs CupertinoSliverNavigationBar

### Material (Before)
```dart
Scaffold(
  appBar: AppBar(
    title: const Text('Todos'),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: _openAddTodo,
    child: const Icon(Icons.add),
  ),
  body: ListView.builder(
    physics: const ClampingScrollPhysics(),
    itemCount: todos.length,
    itemBuilder: (context, index) {
      final todo = todos[index];
      return ListTile(
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) { ... },
        ),
        title: Text(todo.title),
        subtitle: Text(todo.category),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _openDetails(todo),
      );
    },
  ),
)
```

### iOS (After)
```dart
CupertinoPageScaffold(
  child: CustomScrollView(
    physics: const BouncingScrollPhysics(
      parent: AlwaysScrollableScrollPhysics(),
    ),
    slivers: [
      CupertinoSliverNavigationBar(
        largeTitle: const Text('Todos'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _openAddTodo,
          child: const Icon(CupertinoIcons.add),
        ),
      ),
      SliverSafeArea(
        top: false,
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final todo = todos[index];
              return _IosTodoTile(
                todo: todo,
                onTap: () => _openDetails(todo),
                onToggle: () { ... },
                showDivider: index < todos.length - 1,
              );
            },
            childCount: todos.length,
          ),
        ),
      ),
    ],
  ),
)
```

---

## 5. iOS-Style Todo Tile (Custom Widget)

```dart
class _IosTodoTile extends StatelessWidget {
  final Todo todo;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  // Circular checkbox
                  GestureDetector(
                    onTap: onToggle,
                    child: Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: todo.isCompleted
                              ? CupertinoColors.activeBlue
                              : CupertinoColors.systemGrey3,
                          width: 2,
                        ),
                        color: todo.isCompleted
                            ? CupertinoColors.activeBlue
                            : CupertinoColors.systemBackground.resolveFrom(context),
                      ),
                      child: todo.isCompleted
                          ? const Icon(CupertinoIcons.checkmark,
                              size: 14, color: CupertinoColors.white)
                          : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(todo.title,
                          style: TextStyle(fontSize: 17,
                            color: CupertinoColors.label.resolveFrom(context))),
                        const SizedBox(height: 2),
                        Text(todo.category,
                          style: TextStyle(fontSize: 14,
                            color: CupertinoColors.secondaryLabel.resolveFrom(context))),
                      ],
                    ),
                  ),
                  // Chevron
                  Icon(CupertinoIcons.chevron_forward,
                    size: 18,
                    color: CupertinoColors.systemGrey3.resolveFrom(context)),
                ],
              ),
            ),
            // Inset divider
            if (showDivider)
              Padding(
                padding: const EdgeInsets.only(left: 60),
                child: Container(
                  height: 0.5,
                  color: CupertinoColors.separator.resolveFrom(context),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
```

---

## 6. Page Transitions — MaterialPageRoute vs CupertinoPageRoute

```dart
// Material — default transition, NO swipe back:
Navigator.push(context,
  MaterialPageRoute(
    builder: (_) => TodoDetailsScreen(todo: todo, onChanged: () => setState(() {})),
  ),
);

// iOS — slide from right + swipe back gesture:
Navigator.push(context,
  CupertinoPageRoute(
    builder: (_) => TodoDetailsScreen(todo: todo, onChanged: () => setState(() {})),
  ),
);

// iOS — full-screen modal (slides up from bottom):
Navigator.push(context,
  CupertinoPageRoute(
    fullscreenDialog: true,
    builder: (_) => const _DemoDestination(title: 'Modal Page', ...),
  ),
);
```

---

## 7. Dialogs — Material vs Cupertino

### Alert Dialog
```dart
// Material:
showDialog(
  context: context,
  builder: (dialogContext) => AlertDialog(
    title: const Text('Delete Todo?'),
    content: const Text('This action cannot be undone.'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),
        child: const Text('Cancel'),
      ),
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),
        child: const Text('Delete', style: TextStyle(color: Colors.red)),
      ),
    ],
  ),
);

// iOS:
showCupertinoDialog(
  context: context,
  builder: (dialogContext) => CupertinoAlertDialog(
    title: const Text('Delete Todo?'),
    content: const Text('This action cannot be undone.'),
    actions: [
      CupertinoDialogAction(
        child: const Text('Cancel'),
        onPressed: () => Navigator.pop(dialogContext),
      ),
      CupertinoDialogAction(
        isDestructiveAction: true,
        child: const Text('Delete'),
        onPressed: () => Navigator.pop(dialogContext),
      ),
    ],
  ),
);
```

### Action Sheet
```dart
showCupertinoModalPopup(
  context: context,
  builder: (sheetContext) => CupertinoActionSheet(
    title: const Text('Sort Todos'),
    message: const Text('Choose how to sort your todo list'),
    actions: [
      CupertinoActionSheetAction(
        onPressed: () => Navigator.pop(sheetContext),
        child: const Text('By Date Created'),
      ),
      CupertinoActionSheetAction(
        onPressed: () => Navigator.pop(sheetContext),
        child: const Text('By Category'),
      ),
      CupertinoActionSheetAction(
        isDestructiveAction: true,
        onPressed: () => Navigator.pop(sheetContext),
        child: const Text('Reset Order'),
      ),
    ],
    cancelButton: CupertinoActionSheetAction(
      onPressed: () => Navigator.pop(sheetContext),
      child: const Text('Cancel'),
    ),
  ),
);
```

### Modal Popup
```dart
showCupertinoModalPopup(
  context: context,
  builder: (modalContext) => Container(
    height: 320,
    decoration: BoxDecoration(
      color: CupertinoColors.systemBackground.resolveFrom(modalContext),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
    ),
    child: SafeArea(
      top: false,
      child: Column(
        children: [
          // Grab handle
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: CupertinoColors.systemGrey4,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Content...
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: SizedBox(
              width: double.infinity,
              child: CupertinoButton.filled(
                onPressed: () => Navigator.pop(modalContext),
                child: const Text('Dismiss'),
              ),
            ),
          ),
        ],
      ),
    ),
  ),
);
```

---

## 8. Text Fields — Material vs Cupertino

```dart
// Material:
TextField(
  controller: _titleController,
  autofocus: true,
  decoration: const InputDecoration(
    labelText: 'Title',
    border: OutlineInputBorder(),
  ),
  textInputAction: TextInputAction.next,
)

// iOS (inside grouped form):
CupertinoFormSection.insetGrouped(
  header: const Text('DETAILS'),
  children: [
    CupertinoTextFormFieldRow(
      controller: _titleController,
      placeholder: 'Title',
      autofocus: true,
      textInputAction: TextInputAction.next,
    ),
    CupertinoTextFormFieldRow(
      controller: _descController,
      placeholder: 'Description (optional)',
      maxLines: 3,
    ),
  ],
)
```

---

## 9. Tab Bar — NavigationBar vs CupertinoTabBar

```dart
// Material:
Scaffold(
  body: screens[_selectedTab],
  bottomNavigationBar: NavigationBar(
    selectedIndex: _selectedTab,
    onDestinationSelected: (i) => setState(() => _selectedTab = i),
    destinations: const [
      NavigationDestination(icon: Icon(Icons.list), label: 'Todos'),
      NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Dialogs'),
      NavigationDestination(icon: Icon(Icons.swap_horiz), label: 'Navigation'),
      NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
    ],
  ),
)

// iOS:
CupertinoTabScaffold(
  tabBar: CupertinoTabBar(
    items: const [
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.list_bullet), label: 'Todos'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.bubble_left_bubble_right), label: 'Dialogs'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.arrow_right_arrow_left), label: 'Navigation'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.gear), label: 'Settings'),
    ],
  ),
  tabBuilder: (context, index) {
    return CupertinoTabView(
      builder: (context) => screens[index],
    );
  },
)
```

---

## 10. Settings Screen — iOS Grouped List Pattern

```dart
// iOS Settings-style switch row with icon badge:
Widget _iosSwitchRow({
  required IconData icon,
  required Color iconColor,
  required String label,
  required bool value,
  required ValueChanged<bool> onChanged,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Row(
      children: [
        Container(
          width: 30, height: 30,
          decoration: BoxDecoration(
            color: iconColor,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(icon, size: 18, color: CupertinoColors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label, style: const TextStyle(fontSize: 17)),
        ),
        CupertinoSwitch(value: value, onChanged: onChanged),
      ],
    ),
  );
}

// Grouped container (rounded white card):
Widget _iosGroupedContainer({required List<Widget> children}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: CupertinoColors.systemBackground.resolveFrom(context),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(children: children),
  );
}

// Section header (uppercase, grey):
Widget _iosSectionHeader(String text) {
  return Padding(
    padding: const EdgeInsets.only(left: 20, bottom: 6),
    child: Text(text,
      style: TextStyle(
        fontSize: 13,
        color: CupertinoColors.secondaryLabel.resolveFrom(context),
        fontWeight: FontWeight.w400,
      ),
    ),
  );
}
```

---

## 11. Floating Mode Toggle (Demo Widget)

```dart
class ModeToggle extends StatelessWidget {
  const ModeToggle({super.key, this.onChanged});
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    return SafeArea(
      child: Align(
        alignment: Alignment.topRight,
        child: Padding(
          padding: const EdgeInsets.only(top: 4, right: 8),
          child: GestureDetector(
            onTap: () {
              UiModeController.instance.toggle();
              onChanged?.call();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: ios
                    ? CupertinoColors.activeBlue.withAlpha(230)
                    : Colors.deepPurple.withAlpha(230),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [ BoxShadow(
                  color: Colors.black.withAlpha(40),
                  blurRadius: 8, offset: const Offset(0, 2),
                )],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    ios ? Icons.android : CupertinoIcons.device_phone_portrait,
                    size: 16, color: Colors.white,
                  ),
                  const SizedBox(width: 6),
                  Text(ios ? 'Android' : 'iOS',
                    style: const TextStyle(
                      color: Colors.white, fontSize: 13,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.swap_horiz,
                    size: 14, color: Colors.white.withAlpha(180)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Usage — wrap any screen:
class WithModeToggle extends StatelessWidget {
  final Widget child;
  final VoidCallback? onChanged;

  const WithModeToggle({super.key, required this.child, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned(top: 0, right: 0, child: ModeToggle(onChanged: onChanged)),
      ],
    );
  }
}
```

---

## 12. Dialog Context Fix — Common Bug

```dart
// BUG — uses parent context inside dialog builder:
showDialog(
  context: context,
  builder: (_) => AlertDialog(
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),  // CRASH when tree rebuilds
        child: const Text('OK'),
      ),
    ],
  ),
);

// FIX — use the dialog builder's own context:
showDialog(
  context: context,
  builder: (dialogContext) => AlertDialog(
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),  // Always safe
        child: const Text('OK'),
      ),
    ],
  ),
);

// For double-pop (close dialog + go back), capture navigator first:
void _deleteTodo() {
  final navigator = Navigator.of(context);

  showCupertinoDialog(
    context: context,
    builder: (dialogContext) => CupertinoAlertDialog(
      actions: [
        CupertinoDialogAction(
          isDestructiveAction: true,
          child: const Text('Delete'),
          onPressed: () {
            TodoStore.instance.remove(widget.todo.id);
            Navigator.pop(dialogContext);  // Close dialog
            navigator.pop();               // Go back (pre-captured)
          },
        ),
      ],
    ),
  );
}
```

---

## 13. Production — Auto-Detect Platform

```dart
import 'dart:io' show Platform;

// Option 1: dart:io (not available on web)
bool get iosMode => Platform.isIOS;

// Option 2: Flutter foundation (works everywhere)
import 'package:flutter/foundation.dart';
bool get iosMode => defaultTargetPlatform == TargetPlatform.iOS;

// Option 3: Adaptive widget pattern
Widget build(BuildContext context) {
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
    case TargetPlatform.macOS:
      return _buildCupertino(context);
    default:
      return _buildMaterial(context);
  }
}
```

---

## 14. Quick Reference — CupertinoColors

```dart
// Dynamic colors that adapt to light/dark mode:
CupertinoColors.label                    // Primary text
CupertinoColors.secondaryLabel           // Subtitle text
CupertinoColors.systemBackground         // White card background
CupertinoColors.systemGroupedBackground  // Grey page background
CupertinoColors.separator                // Divider color (0.5px)
CupertinoColors.systemGrey3              // Chevron / placeholder
CupertinoColors.activeBlue               // Primary action color
CupertinoColors.destructiveRed           // Delete / destructive
CupertinoColors.activeGreen              // Success / toggle on

// IMPORTANT: Use .resolveFrom(context) for dynamic colors:
CupertinoColors.label.resolveFrom(context)
CupertinoColors.separator.resolveFrom(context)
```

---

## 15. Quick Reference — CupertinoIcons

```dart
// Common replacements for Material Icons:
CupertinoIcons.add              // Instead of Icons.add
CupertinoIcons.chevron_forward  // Instead of Icons.chevron_right
CupertinoIcons.trash            // Instead of Icons.delete
CupertinoIcons.gear             // Instead of Icons.settings
CupertinoIcons.list_bullet      // Instead of Icons.list
CupertinoIcons.checkmark        // Instead of Icons.check
CupertinoIcons.bell             // Instead of Icons.notifications
CupertinoIcons.moon             // Instead of Icons.dark_mode
CupertinoIcons.hand_draw        // Gesture hint icon
CupertinoIcons.exclamationmark_triangle  // Warning
CupertinoIcons.question_circle  // Help
CupertinoIcons.arrow_right_circle       // Navigate
CupertinoIcons.device_phone_portrait    // Phone icon
```
