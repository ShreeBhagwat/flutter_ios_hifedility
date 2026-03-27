# Why Your Flutter App Doesn't Feel Native on iOS — And How to Fix It

## Presentation Instructions for Claude

Create a professional PowerPoint presentation with 42 slides. Use a modern, clean design with a dark navy/deep blue background and white text. Use a monospace font for code snippets. Accent color: iOS blue (#007AFF). Secondary accent: Material purple (#6750A4). Each slide should have consistent layout. Where indicated, leave large placeholder areas for phone screenshots or video embeds. Code snippets should be in syntax-highlighted code boxes with dark background. Use subtle slide transition animations.

---

## Slide 1: Title Slide

**Title:** Why Your Flutter App Doesn't Feel Native on iOS

**Subtitle:** And How to Fix It — A Live Demo with TodoFlow

**Footer:** [Speaker Name] | [Conference Name] | [Date]

**Design:** Full-width slide. Large bold title. Subtle Flutter logo watermark in background. Two phone mockup outlines at bottom — one showing Material style, one showing iOS style, with a "vs" between them.

[PLACEHOLDER: Two phone mockup images side by side — left showing Material app, right showing iOS Cupertino app]

---

## Slide 2: About Me

**Title:** About Me

- [Your Name]
- [Your Role] at [Company]
- Building production Flutter apps since [year]
- Passionate about platform-native user experiences
- Twitter: @[handle] | GitHub: [handle]

**Design:** Speaker photo placeholder on the right side.

[PLACEHOLDER: Speaker photo — right side of slide]

---

## Slide 3: The Promise of Flutter

**Title:** The Flutter Promise

**Large Quote:**
> "One codebase. Beautiful apps. Any platform."

**Bullet Points:**
- Single codebase for iOS, Android, Web, Desktop
- Hot reload for instant development
- Rich widget catalog out of the box
- 60fps rendering with Skia/Impeller engine
- Massive community and ecosystem

**Design:** Flutter logo prominent. Clean, aspirational feel.

---

## Slide 4: The Reality

**Title:** But Then Your iOS Users Say...

**Large centered quote in a chat bubble style:**

> "It works fine... but it doesn't feel like an iPhone app."
> — Every iOS beta tester, ever

**Design:** Style this like an iMessage conversation bubble. Grey background bubble. Make it feel like real user feedback.

---

## Slide 5: The Impact

**Title:** Why Platform Fidelity Matters

**Four cards/boxes layout:**

| App Store Reviews | User Retention | Trust & Credibility | Accessibility |
|---|---|---|---|
| "Doesn't feel native" = 1-star reviews | 25% higher churn on non-native feeling apps | Users associate native feel with quality and security | Platform conventions support VoiceOver, Dynamic Type, and system gestures |

**Design:** Four equal-width cards with icons above each. Warning icon, chart icon, shield icon, accessibility icon.

---

## Slide 6: What We'll Build Today

**Title:** Agenda — What We'll Cover

**Numbered list with icons:**

1. The 10 things that make Flutter feel "non-native" on iOS
2. Live Demo: TodoFlow App — toggle between modes in real-time
3. Code deep dive for every fix
4. Architecture for platform-adaptive apps
5. Production strategy and checklist

[PLACEHOLDER: Full-screen screenshot of the TodoFlow app in split view — Material on left, iOS on right]

---

## Slide 7: Meet TodoFlow

**Title:** Introducing TodoFlow Demo

**Description:**
A todo app with a live toggle that switches between:
- **Material Mode** — Default Flutter behavior
- **iOS Fidelity Mode** — Native Cupertino experience

**Features demonstrated:**
6 screens | Navigation | Scroll | Dialogs | Forms | Settings | Gestures

**Design:** Show app icon or logo. Clean product-intro feel.

[PLACEHOLDER: App icon / logo for TodoFlow Demo centered on slide]

---

## Slide 8: Section Divider — The Problems

**Title:** PART 1

**Large text:** The 10 Problems

**Subtitle:** What makes Flutter feel like "Flutter" instead of "iOS"

**Design:** Bold section divider. Dark background. Large typography. Number "10" in oversized faded text behind.

---

## Slide 9: Problem #1 — Navigation Bar

**Title:** Problem #1: Navigation Bar

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| Small static AppBar title | Large title that collapses on scroll |
| Back arrow icon | "< Back" text label |
| No scroll interaction | Smooth shrink animation |
| Fixed height | Dynamic height |

[PLACEHOLDER: LEFT — Phone screenshot showing Material AppBar with "Todos" title]
[PLACEHOLDER: RIGHT — Phone screenshot showing iOS large title navigation bar]

---

## Slide 10: Fix #1 — Navigation Bar Code

**Title:** Fix #1: CupertinoSliverNavigationBar

**Two code blocks side by side:**

**Before (Material):**
```dart
Scaffold(
  appBar: AppBar(
    title: const Text('Todos'),
  ),
  body: ListView.builder(...)
)
```

**After (iOS):**
```dart
CupertinoPageScaffold(
  child: CustomScrollView(
    slivers: [
      CupertinoSliverNavigationBar(
        largeTitle: const Text('Todos'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _openAddTodo,
          child: const Icon(CupertinoIcons.add),
        ),
      ),
      SliverList(...)
    ],
  ),
)
```

**Callout box:** Large title collapses on scroll + trailing button follows iOS convention

---

## Slide 11: Problem #2 — Scroll Physics

**Title:** Problem #2: Scroll Physics

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| Hard stop at edges | Bouncy rubber-band overscroll |
| Android glow effect | No glow — just smooth bounce |
| Feels rigid and mechanical | Feels elastic and alive |

**Fun fact callout:** Steve Jobs personally demoed bounce scrolling at the first iPhone launch in 2007. It's been iOS muscle memory for 19 years.

[PLACEHOLDER: LEFT — Phone video/GIF showing clamping scroll hitting bottom edge hard]
[PLACEHOLDER: RIGHT — Phone video/GIF showing bouncing scroll with rubber band effect]

---

## Slide 12: Fix #2 — Scroll Physics Code

**Title:** Fix #2: BouncingScrollPhysics

**Before:**
```dart
ListView.builder(
  // Default: ClampingScrollPhysics
  itemCount: todos.length,
  itemBuilder: (context, index) => ...,
)
```

**After:**
```dart
CustomScrollView(
  physics: const BouncingScrollPhysics(
    parent: AlwaysScrollableScrollPhysics(),
  ),
  slivers: [
    CupertinoSliverNavigationBar(
      largeTitle: const Text('Todos'),
    ),
    SliverList(...)
  ],
)
```

**Callout box:** `AlwaysScrollableScrollPhysics` lets content bounce even when the list is shorter than the screen.

---

## Slide 13: Problem #3 — List Items

**Title:** Problem #3: List Style & Density

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| `ListTile` — compact layout | Generous padding (20px horizontal) |
| Full-width dividers | Inset dividers (start after icon) |
| `Checkbox` widget | Circular checkmark |
| `Icons.chevron_right` | `CupertinoIcons.chevron_forward` |
| 14px body text | 17px body text |

[PLACEHOLDER: LEFT — Phone screenshot showing Material ListTile todos]
[PLACEHOLDER: RIGHT — Phone screenshot showing iOS-style custom todo tiles]

---

## Slide 14: Fix #3 — iOS List Tile Code

**Title:** Fix #3: Custom iOS-Style List Tile

```dart
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  child: Row(
    children: [
      // Circular checkbox
      Container(
        width: 24, height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: todo.isCompleted
                ? CupertinoColors.activeBlue
                : CupertinoColors.systemGrey3,
            width: 2,
          ),
          color: todo.isCompleted ? CupertinoColors.activeBlue : Colors.transparent,
        ),
        child: todo.isCompleted
            ? const Icon(CupertinoIcons.checkmark, size: 14, color: CupertinoColors.white)
            : null,
      ),
      const SizedBox(width: 16),
      Expanded(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(todo.title, style: TextStyle(fontSize: 17)),
          Text(todo.category, style: TextStyle(fontSize: 14,
              color: CupertinoColors.secondaryLabel.resolveFrom(context))),
        ],
      )),
      Icon(CupertinoIcons.chevron_forward, size: 18,
          color: CupertinoColors.systemGrey3.resolveFrom(context)),
    ],
  ),
)
```

---

## Slide 15: Fix #3 continued — Inset Dividers

**Title:** The 0.5px Inset Divider

**Side by side visual:**

**Material:** Full-width, 1px divider
**iOS:** 0.5px divider, indented to align with text content

```dart
// iOS inset divider:
Padding(
  padding: const EdgeInsets.only(left: 60),  // Align with content, not edge
  child: Container(
    height: 0.5,                              // Half-point — iOS standard
    color: CupertinoColors.separator.resolveFrom(context),
  ),
)
```

**Callout:** `.resolveFrom(context)` makes the color adapt to dark mode automatically.

[PLACEHOLDER: Close-up comparison — Material full divider vs iOS inset divider]

---

## Slide 16: Problem #4 — Page Transitions

**Title:** Problem #4: Page Transitions & Back Gesture

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| Fade + slide up animation | Slide from right to left |
| Back button only | Swipe from left edge to go back |
| No interactive gesture | Interactive pop with parallax |
| Previous page disappears | Previous page visible underneath |

**Large callout:** This is the #1 complaint from iOS users about Flutter apps!

[PLACEHOLDER: LEFT — Phone video showing Material page push animation]
[PLACEHOLDER: RIGHT — Phone video showing Cupertino slide + swipe-back gesture]

---

## Slide 17: Fix #4 — Page Transitions Code

**Title:** Fix #4: One Word Change — Massive Impact

**Before:**
```dart
Navigator.push(context,
  MaterialPageRoute(
    builder: (_) => TodoDetailsScreen(todo: todo),
  ),
);
```

**After:**
```dart
Navigator.push(context,
  CupertinoPageRoute(
    builder: (_) => TodoDetailsScreen(todo: todo),
  ),
);
```

**What you get for free:**
- Slide-from-right transition
- Interactive swipe-back gesture
- Previous page parallax effect
- Native iOS spring animation curve

**Callout:** Highest ROI change. One word → native navigation feel.

---

## Slide 18: Problem #5 — Dialogs

**Title:** Problem #5: Dialogs & Action Sheets

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| Rectangular `AlertDialog` | Rounded `CupertinoAlertDialog` with blur |
| `showModalBottomSheet` | `CupertinoActionSheet` from bottom |
| Drop shadow | Background vibrancy/blur |
| Inline text buttons | Stacked full-width buttons |

[PLACEHOLDER: LEFT — Phone screenshot showing Material AlertDialog]
[PLACEHOLDER: RIGHT — Phone screenshot showing CupertinoAlertDialog with blur background]

---

## Slide 19: Fix #5 — Alert Dialog Code

**Title:** Fix #5: Cupertino Alert Dialog

**Before (Material):**
```dart
showDialog(
  context: context,
  builder: (dialogContext) => AlertDialog(
    title: const Text('Delete Todo?'),
    content: const Text('This cannot be undone.'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),
        child: const Text('Cancel')),
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),
        child: const Text('Delete',
          style: TextStyle(color: Colors.red))),
    ],
  ),
);
```

**After (iOS):**
```dart
showCupertinoDialog(
  context: context,
  builder: (dialogContext) => CupertinoAlertDialog(
    title: const Text('Delete Todo?'),
    content: const Text('This cannot be undone.'),
    actions: [
      CupertinoDialogAction(
        child: const Text('Cancel'),
        onPressed: () => Navigator.pop(dialogContext)),
      CupertinoDialogAction(
        isDestructiveAction: true,  // Auto-red text
        child: const Text('Delete'),
        onPressed: () => Navigator.pop(dialogContext)),
    ],
  ),
);
```

---

## Slide 20: Fix #5 continued — Action Sheet

**Title:** Fix #5: Cupertino Action Sheet

```dart
showCupertinoModalPopup(
  context: context,
  builder: (sheetContext) => CupertinoActionSheet(
    title: const Text('Sort Todos'),
    message: const Text('Choose sort order'),
    actions: [
      CupertinoActionSheetAction(
        onPressed: () => Navigator.pop(sheetContext),
        child: const Text('By Date')),
      CupertinoActionSheetAction(
        onPressed: () => Navigator.pop(sheetContext),
        child: const Text('By Category')),
      CupertinoActionSheetAction(
        isDestructiveAction: true,
        onPressed: () => Navigator.pop(sheetContext),
        child: const Text('Reset Order')),
    ],
    cancelButton: CupertinoActionSheetAction(
      onPressed: () => Navigator.pop(sheetContext),
      child: const Text('Cancel')),
  ),
);
```

[PLACEHOLDER: Phone screenshot showing CupertinoActionSheet with blur and cancel button]

---

## Slide 21: Problem #6 — Text Fields

**Title:** Problem #6: Text Input Fields

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| Outlined or underlined `TextField` | Rounded rect `CupertinoTextField` |
| Floating label animation | Placeholder text |
| Standalone fields | Grouped form sections |

[PLACEHOLDER: LEFT — Phone screenshot showing Material TextField form]
[PLACEHOLDER: RIGHT — Phone screenshot showing Cupertino grouped form section]

---

## Slide 22: Fix #6 — Text Field Code

**Title:** Fix #6: Cupertino Form Sections

**Before:**
```dart
TextField(
  controller: _titleController,
  decoration: const InputDecoration(
    labelText: 'Title',
    border: OutlineInputBorder(),
  ),
)
```

**After:**
```dart
CupertinoFormSection.insetGrouped(
  header: const Text('DETAILS'),
  children: [
    CupertinoTextFormFieldRow(
      controller: _titleController,
      placeholder: 'Title',
      autofocus: true,
    ),
    CupertinoTextFormFieldRow(
      controller: _descController,
      placeholder: 'Description (optional)',
      maxLines: 3,
    ),
  ],
)
```

**Callout:** Grouped sections with uppercase headers — exactly like iOS Settings.

---

## Slide 23: Problem #7 — Switches & Toggles

**Title:** Problem #7: Switches

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| Small `Switch` widget | Wider `CupertinoSwitch` |
| `SwitchListTile` | Custom row with icon badge + switch |
| Material 3 thumb style | Green on / grey off |

[PLACEHOLDER: LEFT — Phone screenshot showing Material SwitchListTile rows]
[PLACEHOLDER: RIGHT — Phone screenshot showing iOS Settings-style rows with icon badges]

---

## Slide 24: Fix #7 — iOS Settings Row Code

**Title:** Fix #7: iOS Settings-Style Rows

```dart
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  child: Row(
    children: [
      // Icon badge — colored rounded square
      Container(
        width: 30, height: 30,
        decoration: BoxDecoration(
          color: CupertinoColors.systemRed,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Icon(CupertinoIcons.bell, size: 18,
            color: CupertinoColors.white),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Text('Notifications', style: TextStyle(fontSize: 17)),
      ),
      CupertinoSwitch(
        value: _notifications,
        onChanged: (v) => setState(() => _notifications = v),
      ),
    ],
  ),
)
```

**Callout:** The colored icon badge with 7px border radius is the signature iOS Settings look.

---

## Slide 25: Problem #8 — Buttons

**Title:** Problem #8: Buttons & FAB

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| `FloatingActionButton` | No FAB — button in nav bar |
| Ripple / ink splash on tap | Opacity fade on tap |
| `ElevatedButton`, `FilledButton` | `CupertinoButton`, `CupertinoButton.filled` |

**Large callout:** iOS has NO concept of a Floating Action Button. It's an instant giveaway.

[PLACEHOLDER: LEFT — Phone screenshot showing FAB on todo list]
[PLACEHOLDER: RIGHT — Phone screenshot showing + button in CupertinoNavigationBar]

---

## Slide 26: Fix #8 — Buttons Code

**Title:** Fix #8: Cupertino Buttons

**FAB replacement:**
```dart
// Instead of FAB, put action in nav bar:
CupertinoSliverNavigationBar(
  largeTitle: const Text('Todos'),
  trailing: CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: _openAddTodo,
    child: const Icon(CupertinoIcons.add),
  ),
)
```

**Filled button:**
```dart
// Material:
FilledButton.icon(
  onPressed: _save,
  icon: const Icon(Icons.add),
  label: const Text('Add Todo'),
)

// iOS:
CupertinoButton.filled(
  onPressed: _save,
  child: const Text('Save'),
)
```

---

## Slide 27: Problem #9 — Tab Bar

**Title:** Problem #9: Bottom Tab Bar

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| `NavigationBar` (M3) | `CupertinoTabBar` |
| Pill-shaped indicator | Tinted icon, no pill |
| `Icons.*` | `CupertinoIcons.*` |
| Single navigation stack | Per-tab navigation stack |

[PLACEHOLDER: LEFT — Phone screenshot showing Material NavigationBar with pill indicator]
[PLACEHOLDER: RIGHT — Phone screenshot showing CupertinoTabBar]

---

## Slide 28: Fix #9 — Tab Bar Code

**Title:** Fix #9: CupertinoTabScaffold

```dart
CupertinoTabScaffold(
  tabBar: CupertinoTabBar(
    items: const [
      BottomNavigationBarItem(
        icon: Icon(CupertinoIcons.list_bullet),
        label: 'Todos'),
      BottomNavigationBarItem(
        icon: Icon(CupertinoIcons.bubble_left_bubble_right),
        label: 'Dialogs'),
      BottomNavigationBarItem(
        icon: Icon(CupertinoIcons.arrow_right_arrow_left),
        label: 'Navigation'),
      BottomNavigationBarItem(
        icon: Icon(CupertinoIcons.gear),
        label: 'Settings'),
    ],
  ),
  tabBuilder: (context, index) {
    return CupertinoTabView(
      builder: (context) => screens[index],
    );
  },
)
```

**Callout:** `CupertinoTabView` gives each tab its OWN navigation stack — tabs remember their state.

---

## Slide 29: Problem #10 — SafeArea & Spacing

**Title:** Problem #10: Layout, Spacing & SafeArea

**Two-column layout:**

| Material (Default) | iOS (Expected) |
|---|---|
| `Scaffold` handles safe area | Manual `SafeArea` with correct insets |
| 16px padding | 20px horizontal padding |
| Dense layout | Generous spacing |
| White background | Grey grouped background |
| 14px body text | 17px body text |

[PLACEHOLDER: LEFT — Phone screenshot showing Material Settings screen (dense, white)]
[PLACEHOLDER: RIGHT — Phone screenshot showing iOS Settings screen (grouped, grey background)]

---

## Slide 30: Fix #10 — SafeArea & Layout Code

**Title:** Fix #10: iOS Layout Conventions

```dart
CupertinoPageScaffold(
  backgroundColor: CupertinoColors.systemGroupedBackground,
  child: SafeArea(
    child: ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        const SizedBox(height: 20),
        CupertinoFormSection.insetGrouped(
          header: const Text('DETAILS'),
          children: [ ... ],
        ),
        const SizedBox(height: 24),  // Section spacing
        CupertinoFormSection.insetGrouped(
          header: const Text('CATEGORY'),
          children: [ ... ],
        ),
      ],
    ),
  ),
)
```

**Key numbers to remember:**
- Body text: 17px
- Horizontal padding: 20px
- Section spacing: 20-24px
- Divider height: 0.5px
- Card border radius: 10px

---

## Slide 31: Section Divider — Architecture

**Title:** PART 2

**Large text:** The Architecture

**Subtitle:** How to structure a platform-adaptive Flutter app

**Design:** Bold section divider. Same style as slide 8.

---

## Slide 32: Architecture Overview

**Title:** TodoFlow App Architecture

```
lib/
├── main.dart              ← Switches MaterialApp / CupertinoApp
├── ui_mode/
│   └── ui_mode_controller.dart  ← Global toggle (ChangeNotifier)
├── models/
│   └── todo.dart          ← Shared business logic
├── widgets/
│   └── mode_toggle.dart   ← Floating demo toggle
└── screens/
    ├── todo_list_screen.dart     ← _buildMaterial() / _buildCupertino()
    ├── add_todo_screen.dart
    ├── todo_details_screen.dart
    ├── settings_screen.dart
    ├── dialog_demo_screen.dart
    └── navigation_demo_screen.dart
```

**Key principle:** Each screen has TWO build methods. Business logic is shared. UI is completely separate.

---

## Slide 33: The Mode Controller

**Title:** Global UI Mode Controller

```dart
class UiModeController extends ChangeNotifier {
  static final UiModeController instance = UiModeController._();
  UiModeController._();

  bool _iosMode = false;

  bool get iosMode => _iosMode;

  set iosMode(bool value) {
    if (_iosMode != value) {
      _iosMode = value;
      notifyListeners();  // Triggers full app rebuild
    }
  }

  void toggle() => iosMode = !_iosMode;
}
```

**Callout:** Singleton + ChangeNotifier. One toggle rebuilds the ENTIRE app — including the root MaterialApp/CupertinoApp.

---

## Slide 34: Root App Switching

**Title:** The Root — MaterialApp vs CupertinoApp

```dart
@override
Widget build(BuildContext context) {
  final ios = UiModeController.instance.iosMode;

  if (ios) {
    return CupertinoApp(
      theme: const CupertinoThemeData(
        primaryColor: CupertinoColors.activeBlue,
      ),
      home: const TodoListScreen(),
    );
  }

  return MaterialApp(
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      useMaterial3: true,
    ),
    home: const TodoListScreen(),
  );
}
```

**Callout:** Switching the ROOT app is critical. MaterialApp vs CupertinoApp controls default transitions, scroll behavior, themes, and text styles globally.

---

## Slide 35: Screen Pattern

**Title:** The Dual-Build Screen Pattern

```dart
class SettingsScreen extends StatefulWidget { ... }

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;  // Shared state

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    final content = ios
        ? _buildCupertino(context)
        : _buildMaterial(context);
    return WithModeToggle(child: content);
  }

  Widget _buildCupertino(BuildContext context) {
    // 100% Cupertino widgets only
  }

  Widget _buildMaterial(BuildContext context) {
    // 100% Material widgets only
  }
}
```

**Rule:** NEVER mix Material and Cupertino in the same build method.

---

## Slide 36: Section Divider — Live Demo

**Title:** PART 3

**Large text:** Live Demo

**Subtitle:** Let's see it in action

**Design:** Bold section divider. Add a "play" icon or screen recording icon.

[PLACEHOLDER: Large play button icon centered on slide]

---

## Slide 37: Demo Flow

**Title:** Demo Script — Follow Along

**Step-by-step with arrows:**

1. Open app in **Material mode** (default)
   → Notice: AppBar, FAB, clamping scroll, ListTile
2. Tap a todo → see **Material page transition**
   → Try swiping back — nothing happens
3. Open **Dialogs tab** → show AlertDialog, BottomSheet
4. Tap the toggle pill → **Switch to iOS mode**
5. Same screens, **completely different feel**
   → Large title, bounce scroll, custom tiles
6. Tap a todo → **slide from right**, swipe back works!
7. Open **Dialogs tab** → CupertinoAlertDialog with blur
8. Open **Settings** → iPhone Settings clone

[PLACEHOLDER: Full-width phone screenshot or video embed showing the toggle moment]

---

## Slide 38: Live Demo — Todo List

**Title:** Demo: Todo List Screen

**Design:** Two large phone screenshots side by side with a toggle arrow between them.

[PLACEHOLDER: LEFT — Full phone screenshot: Material todo list (AppBar, FAB, ListTile, clamping scroll)]
[PLACEHOLDER: RIGHT — Full phone screenshot: iOS todo list (large title, custom tiles, bounce scroll)]
[PLACEHOLDER: CENTER — Toggle arrow/animation icon between the two]

---

## Slide 39: Live Demo — Dialogs

**Title:** Demo: Dialog Comparison

**Design:** Two large phone screenshots side by side.

[PLACEHOLDER: LEFT — Full phone screenshot: Material AlertDialog]
[PLACEHOLDER: RIGHT — Full phone screenshot: CupertinoAlertDialog with blur background]

---

## Slide 40: Live Demo — Settings

**Title:** Demo: Settings Screen

**Design:** Two large phone screenshots side by side.

[PLACEHOLDER: LEFT — Full phone screenshot: Material Settings (SwitchListTile, dense, white)]
[PLACEHOLDER: RIGHT — Full phone screenshot: iOS Settings (grouped sections, icon badges, grey bg)]

---

## Slide 41: Live Demo — Navigation

**Title:** Demo: Swipe-Back Gesture

**Design:** Large video area.

[PLACEHOLDER: Phone video/GIF showing swipe-back gesture working in iOS mode — finger swiping from left edge, page sliding away with parallax]

**Callout:** `CupertinoPageRoute` gives you this gesture for FREE. Zero extra code.

---

## Slide 42: Gotcha — Dialog Context Bug

**Title:** Gotcha: The Deactivated Widget Bug

**Error message in red code box:**
```
FlutterError: Looking up a deactivated widget's ancestor is unsafe.
At this point the state of the widget's element tree is no longer stable.
```

**Bug code (crossed out / red highlight):**
```dart
// BUG — parent context used inside dialog:
showDialog(
  context: context,
  builder: (_) => AlertDialog(   // Ignores dialog context!
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),  // CRASH!
```

**Fix code (green highlight):**
```dart
// FIX — use the dialog's own context:
showDialog(
  context: context,
  builder: (dialogContext) => AlertDialog(
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),  // Safe!
```

**Rule:** Always use the builder's context for Navigator.pop — never the parent's.

---

## Slide 43: Production Strategy

**Title:** For Production — Auto-Detect Platform

```dart
import 'dart:io' show Platform;

// No toggle needed in production:
bool get iosMode => Platform.isIOS;

// Or using Flutter's foundation:
import 'package:flutter/foundation.dart';

bool get iosMode =>
    defaultTargetPlatform == TargetPlatform.iOS;
```

**Three use cases:**
| Production App | Conference Demo | Design Review |
|---|---|---|
| Auto-detect platform | Toggle for live switching | Toggle for stakeholder comparison |
| `Platform.isIOS` | `UiModeController.toggle()` | `UiModeController.toggle()` |

---

## Slide 44: The Complete Checklist

**Title:** iOS Fidelity Checklist — 15 Items

**Table with checkboxes:**

| # | Replace This | With This |
|---|---|---|
| 1 | `MaterialApp` | `CupertinoApp` |
| 2 | `AppBar` | `CupertinoSliverNavigationBar` |
| 3 | `ClampingScrollPhysics` | `BouncingScrollPhysics` |
| 4 | `MaterialPageRoute` | `CupertinoPageRoute` |
| 5 | `AlertDialog` | `CupertinoAlertDialog` |
| 6 | `showModalBottomSheet` | `CupertinoActionSheet` |
| 7 | `TextField` | `CupertinoTextField` |
| 8 | `Switch` | `CupertinoSwitch` |
| 9 | `ElevatedButton` / FAB | `CupertinoButton` |
| 10 | `NavigationBar` | `CupertinoTabBar` |
| 11 | `ListTile` | Custom rows (20px padding, 17px text) |
| 12 | `Divider` | 0.5px inset `Container` |
| 13 | `Colors.*` | `CupertinoColors.*` (.resolveFrom) |
| 14 | `Icons.*` | `CupertinoIcons.*` |
| 15 | `Scaffold` SafeArea | Manual `SafeArea` + correct insets |

**Design:** Make this look like a printable checklist. Checkmark icons.

---

## Slide 45: Key Takeaways

**Title:** 5 Key Takeaways

**Large numbered list:**

1. **Flutter CAN feel native on iOS** — the tools are all there
2. **`CupertinoPageRoute`** is the single highest-impact change (swipe-back!)
3. **`BouncingScrollPhysics`** — one line of code, massive perception shift
4. **Never mix Material + Cupertino** in the same build — commit fully
5. **Test on real iOS devices** — the simulator doesn't capture the "feel"

**Large quote at bottom:**
> "The difference between a good app and a great app is the 100 details you didn't think anyone would notice."

---

## Slide 46: Resources

**Title:** Resources & Links

**Four resource cards:**

| TodoFlow Demo App | Flutter Cupertino Docs | Apple HIG | CupertinoIcons |
|---|---|---|---|
| github.com/[your-handle]/todoflow-demo | flutter.dev → Cupertino widgets | developer.apple.com → Human Interface Guidelines | api.flutter.dev → CupertinoIcons class |

[PLACEHOLDER: QR code linking to the GitHub repo]

---

## Slide 47: Thank You

**Title:** Thank You!

**Large centered text:**

> "This looks like Flutter" → "This feels like iOS"

**Subtitle:** Questions?

**Contact info:**
- Twitter: @[handle]
- GitHub: github.com/[handle]
- Email: [email]

**Design:** Clean closing slide. Same style as title slide. Two phone mockups — but this time both look native on their respective platforms.

[PLACEHOLDER: Two phone mockups — Android showing Material, iPhone showing Cupertino — both looking native and polished]

---

## Design Notes for Claude PowerPoint

**Color Palette:**
- Background: #1A1A2E (dark navy) or white for light mode slides
- Primary accent: #007AFF (iOS blue)
- Secondary accent: #6750A4 (Material purple)
- Code background: #1E1E1E (VS Code dark)
- Code text: #D4D4D4 with syntax highlighting
- Success/fix: #34C759 (iOS green)
- Error/bug: #FF3B30 (iOS red)

**Typography:**
- Titles: SF Pro Display Bold or similar sans-serif, 36-44pt
- Body: SF Pro Text Regular, 20-24pt
- Code: JetBrains Mono or SF Mono, 14-16pt
- Captions: 14pt, grey

**Layout Rules:**
- All code blocks: dark background rounded rectangle with padding
- Before/After comparisons: two columns with clear labels
- Phone screenshots: use iPhone 15 Pro mockup frames
- Placeholder areas: at least 40-50% of slide area for screenshots/videos
- Callout boxes: rounded rect with colored left border

**Slide Transitions:**
- Default: Fade or Push
- Section dividers: Zoom or Cover
- Demo slides: None (instant) for quick toggling
