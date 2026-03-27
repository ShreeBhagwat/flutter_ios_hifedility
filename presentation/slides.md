# TodoFlow Demo — Presentation Slides
# "Why Your Flutter App Doesn't Feel Native on iOS (And How to Fix It)"
# ~40 Slides | Conference Talk Format

---

## SLIDE 1 — Title Slide

**Title:** Why Your Flutter App Doesn't Feel Native on iOS

**Subtitle:** And How to Fix It — A Live Coding Demo

**Speaker:** [Your Name]

**Event:** [Conference Name] | [Date]

**Visual:** Show both phones side by side — one Material, one Cupertino

---

## SLIDE 2 — About Me

**Title:** About Me

- [Your Name] — [Your Role]
- Building with Flutter since [year]
- Passionate about platform-native experiences
- [Twitter/GitHub/LinkedIn handles]

**Speaker Notes:**
Keep this brief. The audience is here for the content, not the bio.

---

## SLIDE 3 — The Promise of Flutter

**Title:** The Promise of Flutter

> "One codebase. Multiple platforms. Beautiful apps."
> — Flutter.dev

- Single codebase for iOS, Android, Web, Desktop
- Hot reload for rapid development
- Rich widget library
- 60fps rendering engine

**Speaker Notes:**
Flutter delivers on its promise of cross-platform development. But there's a catch that many developers miss...

---

## SLIDE 4 — The Reality Check

**Title:** But There's a Problem...

> "It looks like Flutter, not like iOS."
> — Every iOS user testing your app

- Users notice when something feels "off"
- iOS users are especially sensitive to platform conventions
- Small details add up to a non-native experience

**Speaker Notes:**
iOS users are trained by years of consistent design language. When an app breaks those patterns, they notice immediately — even if they can't explain what's wrong.

---

## SLIDE 5 — The Cost of Ignoring Platform Fidelity

**Title:** Why Does This Matter?

- **App Store reviews:** "Doesn't feel like an iPhone app" (1 star)
- **User retention:** 25% higher churn on non-native feeling apps
- **Trust:** Users associate native feel with quality and security
- **Accessibility:** Platform conventions support VoiceOver, Dynamic Type

**Speaker Notes:**
This isn't just about aesthetics. Platform fidelity directly impacts your app's success metrics.

---

## SLIDE 6 — What We'll Cover Today

**Title:** Agenda

1. What makes a Flutter app feel "non-native" on iOS
2. The 10 key differences between Material and Cupertino
3. Live Demo: TodoFlow App — toggle between modes in real-time
4. Code walkthrough for each fix
5. Architecture for platform-adaptive apps
6. Best practices and takeaways

**Speaker Notes:**
We'll use a real app — TodoFlow — that has a live toggle between Material and iOS mode. You'll see the differences side by side.

---

## SLIDE 7 — Section Divider

**Title:** PART 1: The Problems

**Subtitle:** 10 Things That Make Your Flutter App Feel Like "Flutter" on iOS

---

## SLIDE 8 — Problem #1: Navigation Bar

**Title:** Problem #1 — Navigation Bar

| Material (Default) | iOS (Expected) |
|---|---|
| Small AppBar title, centered | Large title that collapses on scroll |
| Back arrow icon | "< Back" text with chevron |
| No scroll interaction | Title shrinks as you scroll |

```dart
// What most developers write:
Scaffold(
  appBar: AppBar(
    title: const Text('Todos'),
  ),
)
```

**Speaker Notes:**
The iOS large title navigation bar is one of the most recognizable iOS patterns. Using a Material AppBar immediately signals "this isn't a native app."

---

## SLIDE 9 — Fix #1: Navigation Bar

**Title:** Fix #1 — CupertinoSliverNavigationBar

```dart
// What iOS users expect:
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
      // ... sliver list content
    ],
  ),
)
```

**Key points:**
- Large title collapses smoothly on scroll
- Trailing button follows iOS conventions
- Automatic back navigation text

---

## SLIDE 10 — Problem #2: Scroll Physics

**Title:** Problem #2 — Scroll Physics

| Material (Default) | iOS (Expected) |
|---|---|
| Hard stop at edges (Clamping) | Bouncy overscroll (Rubber band) |
| Android-style glow effect | No glow, just bounce |
| Feels rigid | Feels elastic and alive |

```dart
// Default Flutter behavior:
ListView.builder(
  // Uses ClampingScrollPhysics by default on Android
  itemCount: todos.length,
  itemBuilder: (context, index) => ...,
)
```

**Speaker Notes:**
This is one of the first things iOS users notice. The bounce scroll is deeply ingrained in the iOS experience — it's been there since the original iPhone in 2007.

---

## SLIDE 11 — Fix #2: Scroll Physics

**Title:** Fix #2 — BouncingScrollPhysics

```dart
// iOS-native scroll behavior:
CustomScrollView(
  physics: const BouncingScrollPhysics(
    parent: AlwaysScrollableScrollPhysics(),
  ),
  slivers: [
    CupertinoSliverNavigationBar(
      largeTitle: const Text('Todos'),
    ),
    SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => _buildTodoTile(todos[index]),
        childCount: todos.length,
      ),
    ),
  ],
)
```

**Key points:**
- `BouncingScrollPhysics` — rubber band effect at edges
- `AlwaysScrollableScrollPhysics` — allows bounce even when content is short
- Combined with `CustomScrollView` for sliver-based layouts

---

## SLIDE 12 — Problem #3: List Style

**Title:** Problem #3 — List Items

| Material (Default) | iOS (Expected) |
|---|---|
| `ListTile` with dense layout | Grouped sections with spacing |
| Material dividers | Inset separators (indented from left) |
| Leading icons in circles | SF Symbol style icons |
| Checkbox widget | Circular checkmarks |

**Speaker Notes:**
iOS lists have a very specific visual language — grouped sections, inset dividers that start after the icon, and more generous vertical spacing.

---

## SLIDE 13 — Fix #3: List Style

**Title:** Fix #3 — iOS-Style List Items

```dart
// Custom iOS-style todo tile:
Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 20, vertical: 12,
  ),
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
          color: todo.isCompleted
              ? CupertinoColors.activeBlue
              : Colors.transparent,
        ),
        child: todo.isCompleted
            ? const Icon(CupertinoIcons.checkmark,
                size: 14, color: CupertinoColors.white)
            : null,
      ),
      const SizedBox(width: 16),
      // Title + subtitle
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(todo.title,
              style: TextStyle(fontSize: 17)),
            Text(todo.category,
              style: TextStyle(fontSize: 14,
                color: CupertinoColors.secondaryLabel)),
          ],
        ),
      ),
      // iOS chevron
      Icon(CupertinoIcons.chevron_forward,
        size: 18,
        color: CupertinoColors.systemGrey3),
    ],
  ),
)
```

**Key points:**
- 17pt font size (iOS standard body text)
- `CupertinoColors.secondaryLabel` for subtitles
- Chevron forward icon (not `Icons.chevron_right`)
- Inset dividers starting at content edge (not full width)

---

## SLIDE 14 — Inset Dividers Detail

**Title:** Fix #3 (continued) — Inset Dividers

```dart
// iOS-style inset divider:
if (showDivider)
  Padding(
    padding: const EdgeInsets.only(left: 60),
    child: Container(
      height: 0.5,  // Half-point divider
      color: CupertinoColors.separator
          .resolveFrom(context),
    ),
  ),
```

**Visual:** Show side-by-side comparison of full-width Material divider vs inset iOS divider

**Key points:**
- Divider is 0.5px (not 1px like Material)
- Left padding matches content indent (after icon)
- Uses `CupertinoColors.separator` which adapts to dark mode
- `.resolveFrom(context)` resolves dynamic colors

---

## SLIDE 15 — Problem #4: Page Transitions

**Title:** Problem #4 — Page Transitions

| Material (Default) | iOS (Expected) |
|---|---|
| Fade + slide up animation | Slide from right to left |
| No interactive gesture | Swipe from left edge to go back |
| Back button only | Interactive pop gesture |

**Speaker Notes:**
This is HUGE for iOS users. The swipe-back gesture is muscle memory. When it doesn't work, the app feels broken.

---

## SLIDE 16 — Fix #4: Page Transitions

**Title:** Fix #4 — CupertinoPageRoute

```dart
// Material (default):
Navigator.push(context,
  MaterialPageRoute(
    builder: (_) => TodoDetailsScreen(todo: todo),
  ),
);

// iOS (native feel):
Navigator.push(context,
  CupertinoPageRoute(
    builder: (_) => TodoDetailsScreen(todo: todo),
  ),
);
```

**What CupertinoPageRoute gives you for free:**
- Slide-from-right transition
- Interactive swipe-back gesture
- Previous page parallax effect (slides slightly left)
- Matches exact iOS spring animation curve

**Speaker Notes:**
Just changing `MaterialPageRoute` to `CupertinoPageRoute` gives you the native iOS page transition AND the swipe-back gesture. It's one of the highest-impact, lowest-effort changes.

---

## SLIDE 17 — Problem #5: Dialogs

**Title:** Problem #5 — Dialogs & Action Sheets

| Material (Default) | iOS (Expected) |
|---|---|
| `AlertDialog` — rectangular | `CupertinoAlertDialog` — rounded with blur |
| `showModalBottomSheet` | `CupertinoActionSheet` — from bottom |
| Hard shadow | Background blur/vibrancy |
| Text buttons | Stacked action buttons |

---

## SLIDE 18 — Fix #5: Dialogs

**Title:** Fix #5 — Cupertino Dialogs

```dart
// Material dialog:
showDialog(
  context: context,
  builder: (dialogContext) => AlertDialog(
    title: const Text('Delete Todo?'),
    content: const Text('This cannot be undone.'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),
        child: const Text('Cancel'),
      ),
      TextButton(
        onPressed: () => Navigator.pop(dialogContext),
        child: const Text('Delete'),
      ),
    ],
  ),
);
```

```dart
// iOS dialog:
showCupertinoDialog(
  context: context,
  builder: (dialogContext) => CupertinoAlertDialog(
    title: const Text('Delete Todo?'),
    content: const Text('This cannot be undone.'),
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

**Key point:** `isDestructiveAction: true` automatically makes text red — iOS convention.

---

## SLIDE 19 — Fix #5 (continued): Action Sheets

**Title:** Fix #5 — Cupertino Action Sheets

```dart
showCupertinoModalPopup(
  context: context,
  builder: (sheetContext) => CupertinoActionSheet(
    title: const Text('Sort Todos'),
    message: const Text('Choose sort order'),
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

**Key points:**
- Cancel button is visually separated at the bottom
- Blur background
- Destructive actions in red
- Slides up from bottom with spring animation

---

## SLIDE 20 — Problem #6: Text Fields

**Title:** Problem #6 — Text Fields

| Material (Default) | iOS (Expected) |
|---|---|
| `TextField` with underline/outline | `CupertinoTextField` with rounded rect |
| Floating label animation | Placeholder text |
| Material error styling | Inline error text |

---

## SLIDE 21 — Fix #6: Text Fields

**Title:** Fix #6 — CupertinoTextField

```dart
// Material:
TextField(
  controller: _titleController,
  decoration: const InputDecoration(
    labelText: 'Title',
    border: OutlineInputBorder(),
  ),
)

// iOS:
CupertinoTextFormFieldRow(
  controller: _titleController,
  placeholder: 'Title',
  autofocus: true,
  textInputAction: TextInputAction.next,
)
```

**Used inside `CupertinoFormSection.insetGrouped`:**

```dart
CupertinoFormSection.insetGrouped(
  header: const Text('DETAILS'),
  children: [
    CupertinoTextFormFieldRow(
      controller: _titleController,
      placeholder: 'Title',
    ),
    CupertinoTextFormFieldRow(
      controller: _descController,
      placeholder: 'Description (optional)',
      maxLines: 3,
    ),
  ],
)
```

**Key points:**
- Grouped form sections with headers (like iOS Settings)
- Placeholder text instead of floating labels
- Automatic keyboard-safe area handling

---

## SLIDE 22 — Problem #7: Switches

**Title:** Problem #7 — Switches & Toggles

| Material (Default) | iOS (Expected) |
|---|---|
| `Switch` — small, thumb tracks | `CupertinoSwitch` — wider, green/grey |
| `SwitchListTile` | Custom row with icon + switch |
| Material 3 style | iOS Settings style |

---

## SLIDE 23 — Fix #7: Switches

**Title:** Fix #7 — iOS Settings Style Rows

```dart
// Material:
SwitchListTile(
  secondary: const Icon(Icons.notifications),
  title: const Text('Notifications'),
  value: _notifications,
  onChanged: (v) => setState(() => _notifications = v),
)

// iOS Settings style:
Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 16, vertical: 8),
  child: Row(
    children: [
      // Icon badge (like iOS Settings)
      Container(
        width: 30, height: 30,
        decoration: BoxDecoration(
          color: CupertinoColors.systemRed,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Icon(CupertinoIcons.bell,
          size: 18, color: CupertinoColors.white),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Text('Notifications',
          style: TextStyle(fontSize: 17)),
      ),
      CupertinoSwitch(
        value: _notifications,
        onChanged: (v) =>
            setState(() => _notifications = v),
      ),
    ],
  ),
)
```

---

## SLIDE 24 — Problem #8: Buttons

**Title:** Problem #8 — Buttons

| Material (Default) | iOS (Expected) |
|---|---|
| `ElevatedButton`, `FilledButton` | `CupertinoButton` |
| `FloatingActionButton` | Inline button or nav bar action |
| Ripple effect on tap | Opacity change on tap |
| Material 3 shapes | Rounded rect or text-only |

**Speaker Notes:**
FABs are a dead giveaway of Material Design. iOS never uses floating action buttons.

---

## SLIDE 25 — Fix #8: Buttons

**Title:** Fix #8 — Cupertino Buttons

```dart
// Material:
FloatingActionButton(
  onPressed: _openAddTodo,
  child: const Icon(Icons.add),
)

// iOS — button in navigation bar:
CupertinoSliverNavigationBar(
  largeTitle: const Text('Todos'),
  trailing: CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: _openAddTodo,
    child: const Icon(CupertinoIcons.add),
  ),
)

// iOS — filled button:
CupertinoButton.filled(
  onPressed: _save,
  child: const Text('Save'),
)
```

---

## SLIDE 26 — Problem #9: Tab Bar

**Title:** Problem #9 — Tab Bar / Bottom Navigation

| Material (Default) | iOS (Expected) |
|---|---|
| `NavigationBar` (Material 3) | `CupertinoTabBar` |
| Pill-shaped indicator | No indicator, tinted icons |
| Labels sometimes hidden | Labels always visible |
| Different icon style | SF Symbols style |

---

## SLIDE 27 — Fix #9: Tab Bar

**Title:** Fix #9 — CupertinoTabScaffold

```dart
// Material:
Scaffold(
  body: screens[_selectedTab],
  bottomNavigationBar: NavigationBar(
    selectedIndex: _selectedTab,
    onDestinationSelected: (i) =>
        setState(() => _selectedTab = i),
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.list), label: 'Todos'),
      NavigationDestination(
        icon: Icon(Icons.settings), label: 'Settings'),
    ],
  ),
)

// iOS:
CupertinoTabScaffold(
  tabBar: CupertinoTabBar(
    items: const [
      BottomNavigationBarItem(
        icon: Icon(CupertinoIcons.list_bullet),
        label: 'Todos',
      ),
      BottomNavigationBarItem(
        icon: Icon(CupertinoIcons.gear),
        label: 'Settings',
      ),
    ],
  ),
  tabBuilder: (context, index) {
    return CupertinoTabView(
      builder: (context) => screens[index],
    );
  },
)
```

**Key point:** `CupertinoTabView` gives each tab its own navigation stack.

---

## SLIDE 28 — Problem #10: SafeArea & Spacing

**Title:** Problem #10 — SafeArea & Layout Density

| Material (Default) | iOS (Expected) |
|---|---|
| `Scaffold` handles safe area | Manual `SafeArea` + correct insets |
| Dense layout (less padding) | Generous spacing |
| 14-16px font sizes | 17px body text (iOS standard) |
| Padding: 16px | Padding: 20px horizontal |

---

## SLIDE 29 — Fix #10: SafeArea & Spacing

**Title:** Fix #10 — iOS Layout Conventions

```dart
// Material:
Scaffold(
  body: ListView(
    padding: const EdgeInsets.all(16),
    children: [ ... ],
  ),
)

// iOS:
CupertinoPageScaffold(
  backgroundColor:
      CupertinoColors.systemGroupedBackground,
  child: SafeArea(
    child: ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        const SizedBox(height: 20),
        CupertinoFormSection.insetGrouped(
          header: const Text('DETAILS'),
          children: [ ... ],
        ),
      ],
    ),
  ),
)
```

**Key points:**
- `CupertinoColors.systemGroupedBackground` — grey background like iOS Settings
- `SafeArea` for correct notch/home indicator handling
- Grouped sections with uppercase headers
- 20px horizontal padding (not 16px)

---

## SLIDE 30 — Section Divider

**Title:** PART 2: The Architecture

**Subtitle:** How to Build a Platform-Adaptive Flutter App

---

## SLIDE 31 — Architecture Overview

**Title:** App Architecture — TodoFlow Demo

```
lib/
├── main.dart              ← Root: switches MaterialApp / CupertinoApp
├── ui_mode/
│   └── ui_mode_controller.dart  ← Global toggle state
├── models/
│   └── todo.dart          ← Data model + store
├── widgets/
│   └── mode_toggle.dart   ← Floating toggle pill (demo only)
└── screens/
    ├── todo_list_screen.dart
    ├── add_todo_screen.dart
    ├── todo_details_screen.dart
    ├── settings_screen.dart
    ├── dialog_demo_screen.dart
    └── navigation_demo_screen.dart
```

**Key principle:** Each screen has two build methods — `_buildMaterial()` and `_buildCupertino()`. Business logic is shared.

---

## SLIDE 32 — The Mode Controller

**Title:** Global UI Mode Controller

```dart
class UiModeController extends ChangeNotifier {
  static final UiModeController instance =
      UiModeController._();
  UiModeController._();

  bool _iosMode = false;

  bool get iosMode => _iosMode;

  set iosMode(bool value) {
    if (_iosMode != value) {
      _iosMode = value;
      notifyListeners();  // Rebuilds entire app
    }
  }

  void toggle() => iosMode = !_iosMode;
}
```

**Key points:**
- Singleton pattern — one instance across the app
- `ChangeNotifier` — `notifyListeners()` triggers app rebuild
- Simple boolean toggle — could be extended to per-platform detection

---

## SLIDE 33 — Root App Switching

**Title:** Root App — MaterialApp vs CupertinoApp

```dart
class _TodoFlowAppState extends State<TodoFlowApp> {
  @override
  void initState() {
    super.initState();
    UiModeController.instance
        .addListener(_onModeChanged);
  }

  void _onModeChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    if (ios) {
      return CupertinoApp(
        title: 'TodoFlow Demo',
        theme: const CupertinoThemeData(
          primaryColor: CupertinoColors.activeBlue,
        ),
        home: const TodoListScreen(),
      );
    }

    return MaterialApp(
      title: 'TodoFlow Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TodoListScreen(),
    );
  }
}
```

**Key insight:** The ENTIRE app switches — not just individual widgets. This is what makes it feel truly native.

---

## SLIDE 34 — Screen Pattern

**Title:** Screen Pattern — Dual Build Methods

```dart
class SettingsScreen extends StatefulWidget { ... }

class _SettingsScreenState extends State<SettingsScreen> {
  // Shared state
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    final content = ios
        ? _buildCupertino(context)
        : _buildMaterial(context);

    return WithModeToggle(child: content);
  }

  Widget _buildCupertino(BuildContext context) {
    // Pure Cupertino widgets
  }

  Widget _buildMaterial(BuildContext context) {
    // Pure Material widgets
  }
}
```

**Rule:** Never mix Material and Cupertino in the same build. Each method is 100% one system.

---

## SLIDE 35 — Section Divider

**Title:** PART 3: Live Demo

**Subtitle:** Let's See It In Action

---

## SLIDE 36 — Demo Flow

**Title:** Live Demo Script

**Step 1:** Show app in Material mode (default)
- Point out: AppBar, FAB, clamping scroll, ListTile

**Step 2:** Navigate to a todo detail
- Point out: Material transition, no swipe-back

**Step 3:** Open Dialog Demo
- Show Material AlertDialog and BottomSheet

**Step 4:** Tap the toggle pill → Switch to iOS mode

**Step 5:** Same screens, completely different feel
- Large title, bounce scroll, swipe-back gesture

**Step 6:** Open Dialog Demo again
- CupertinoAlertDialog, ActionSheet with blur

**Step 7:** Show Settings screen
- iOS grouped sections vs Material ListTile

**Speaker Notes:**
Toggle on EACH screen to show the difference in context. The audience should have an "aha!" moment with every toggle.

---

## SLIDE 37 — Gotcha: Dialog Context

**Title:** Gotcha — Dialog Context Bug

**Problem:** Tapping OK on a dialog crashes with:

> "Looking up a deactivated widget's ancestor is unsafe"

**Why:** Using parent `context` inside `Navigator.pop()` within dialog builder.

```dart
// BUG:
showDialog(
  context: context,
  builder: (_) => AlertDialog(       // Ignores dialog context!
    actions: [
      TextButton(
        onPressed: () =>
            Navigator.pop(context),   // Parent context — can be deactivated!
        child: const Text('OK'),
      ),
    ],
  ),
);

// FIX:
showDialog(
  context: context,
  builder: (dialogContext) => AlertDialog(  // Use dialog's own context
    actions: [
      TextButton(
        onPressed: () =>
            Navigator.pop(dialogContext),    // Always valid!
        child: const Text('OK'),
      ),
    ],
  ),
);
```

**Rule:** Always use the builder's context for `Navigator.pop`, never the parent's.

---

## SLIDE 38 — Production Strategy

**Title:** For Production Apps — Auto-Detect Platform

```dart
import 'dart:io' show Platform;

// Instead of a manual toggle:
bool get iosMode => Platform.isIOS;

// Or use Flutter's built-in:
import 'package:flutter/foundation.dart';

bool get iosMode =>
    defaultTargetPlatform == TargetPlatform.iOS;
```

**For production, you don't need a toggle.**
Auto-detect the platform and render the right UI.

**The toggle is for:**
- Demos and conference talks
- Design review with stakeholders
- A/B testing both modes on same device

---

## SLIDE 39 — Checklist

**Title:** iOS Fidelity Checklist

| # | Area | Material Widget | Cupertino Replacement |
|---|---|---|---|
| 1 | App shell | `MaterialApp` | `CupertinoApp` |
| 2 | Navigation | `AppBar` | `CupertinoSliverNavigationBar` |
| 3 | Scroll | `ClampingScrollPhysics` | `BouncingScrollPhysics` |
| 4 | Transitions | `MaterialPageRoute` | `CupertinoPageRoute` |
| 5 | Dialogs | `AlertDialog` | `CupertinoAlertDialog` |
| 6 | Action sheets | `showModalBottomSheet` | `CupertinoActionSheet` |
| 7 | Text fields | `TextField` | `CupertinoTextField` |
| 8 | Switches | `Switch` | `CupertinoSwitch` |
| 9 | Buttons | `ElevatedButton` / FAB | `CupertinoButton` |
| 10 | Tab bar | `NavigationBar` | `CupertinoTabBar` |
| 11 | Lists | `ListTile` | Custom rows with 20px padding |
| 12 | Dividers | `Divider` | 0.5px inset `Container` |
| 13 | Colors | `Colors.*` | `CupertinoColors.*` |
| 14 | Icons | `Icons.*` | `CupertinoIcons.*` |
| 15 | SafeArea | Scaffold handles | Manual `SafeArea` |

---

## SLIDE 40 — Key Takeaways

**Title:** Key Takeaways

1. **Flutter CAN feel native on iOS** — it just takes intentional effort
2. **Don't mix Material and Cupertino** randomly — commit to platform
3. **CupertinoPageRoute** is the single highest-impact change (swipe-back!)
4. **BouncingScrollPhysics** takes 1 line to add, massive perception change
5. **Test on real iOS devices** — simulator doesn't capture the "feel"
6. **iOS users notice details** — 17pt text, 0.5px dividers, SF-style icons

> "The difference between a good app and a great app
> is the 100 details you didn't think anyone would notice."

---

## SLIDE 41 — Resources

**Title:** Resources & Links

- **This demo app:** [Your GitHub repo URL]
- **Flutter Cupertino docs:** flutter.dev/docs/development/ui/widgets/cupertino
- **Apple HIG:** developer.apple.com/design/human-interface-guidelines
- **CupertinoIcons gallery:** flutter.dev/docs/development/ui/assets-and-images#cupertino-icons

**Connect with me:**
- Twitter: @[handle]
- GitHub: github.com/[handle]

---

## SLIDE 42 — Thank You

**Title:** Thank You!

**Subtitle:** Questions?

> "This looks like Flutter" → "This feels like iOS"

[Your contact info]

---
