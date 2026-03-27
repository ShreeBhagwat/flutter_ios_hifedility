# Material vs Cupertino — Full Comparison Reference

Use this as a quick-reference handout or appendix slide.

---

## Widget-by-Widget Comparison

| # | Feature | Material Widget | Cupertino Widget | Key Difference |
|---|---------|----------------|-----------------|----------------|
| 1 | App Shell | `MaterialApp` | `CupertinoApp` | Theme system, default transitions |
| 2 | Page Scaffold | `Scaffold` | `CupertinoPageScaffold` | SafeArea handling, background color |
| 3 | Top Nav Bar | `AppBar` | `CupertinoNavigationBar` | Size, back button style |
| 4 | Large Title Nav | N/A (custom) | `CupertinoSliverNavigationBar` | Collapsing large title |
| 5 | Tab Bar | `NavigationBar` (M3) | `CupertinoTabBar` | Indicator style, icon tinting |
| 6 | Tab Scaffold | Manual `IndexedStack` | `CupertinoTabScaffold` | Per-tab navigation stack |
| 7 | Button (filled) | `FilledButton` | `CupertinoButton.filled` | Tap feedback (ripple vs opacity) |
| 8 | Button (text) | `TextButton` | `CupertinoButton` | Styling, padding |
| 9 | FAB | `FloatingActionButton` | Nav bar trailing button | iOS has NO FAB concept |
| 10 | Text Field | `TextField` | `CupertinoTextField` | Border style, placeholder vs label |
| 11 | Form Section | `Card` + manual layout | `CupertinoFormSection.insetGrouped` | Grouped rounded sections |
| 12 | Switch | `Switch` | `CupertinoSwitch` | Size, color, shape |
| 13 | Alert Dialog | `AlertDialog` | `CupertinoAlertDialog` | Shape, blur, button layout |
| 14 | Action Sheet | `showModalBottomSheet` | `CupertinoActionSheet` | Cancel button, blur |
| 15 | Modal Popup | `showModalBottomSheet` | `showCupertinoModalPopup` | Animation, grab handle |
| 16 | Slider | `Slider` | `CupertinoSlider` | Track style |
| 17 | Activity Indicator | `CircularProgressIndicator` | `CupertinoActivityIndicator` | Spinner style |
| 18 | Segmented Control | `SegmentedButton` | `CupertinoSegmentedControl` | Shape, animation |
| 19 | Search Bar | `SearchBar` (M3) | `CupertinoSearchTextField` | Style, cancel button |
| 20 | Date Picker | `showDatePicker` | `CupertinoDatePicker` | Wheel vs calendar |

---

## Behavior Comparison

| Behavior | Material (Default) | iOS Fidelity |
|----------|-------------------|-------------|
| Scroll physics | `ClampingScrollPhysics` — hard stop | `BouncingScrollPhysics` — rubber band |
| Overscroll indicator | Glow effect (Android) | No glow, just bounce |
| Page transition | Fade + slide up | Slide from right |
| Back navigation | Back button / system back | Swipe from left edge |
| Interactive pop | Not supported | `CupertinoPageRoute` (built-in) |
| Modal transition | Slide up | Slide up with spring curve |
| Tap feedback | Ripple / ink splash | Opacity change |
| List dividers | Full-width `Divider` | 0.5px inset from content |
| Body text size | 14-16px | 17px (iOS standard) |
| Horizontal padding | 16px | 20px |
| Section headers | Bold text, any case | UPPERCASE, 13px, grey |
| Background color | White / surface | `systemGroupedBackground` (light grey) |
| Icons | `Icons.*` (Material) | `CupertinoIcons.*` (SF Symbols style) |
| Colors | `Colors.*` (static) | `CupertinoColors.*` (.resolveFrom for dark mode) |

---

## Typography Comparison

| Role | Material | iOS |
|------|---------|-----|
| Large Title | 32px, bold | 34px, bold (SF Pro Display) |
| Title | 22px | 22px (SF Pro Display) |
| Body | 14-16px | 17px (SF Pro Text) |
| Caption/Subtitle | 12px | 14px |
| Section Header | 14px, bold, any case | 13px, regular, UPPERCASE |
| Button text | 14px, uppercase or mixed | 17px, mixed case |

---

## Spacing Comparison

| Element | Material | iOS |
|---------|---------|-----|
| Screen horizontal padding | 16px | 20px |
| List item vertical padding | 8-12px | 12-14px |
| Section spacing | 8-16px | 20-24px |
| Divider thickness | 1px | 0.5px |
| Divider indent | 0 (full width) | Left-aligned to content (after icon) |
| Card border radius | 12px (M3) | 10px |
| Icon badge radius | Circular | 7px rounded rect |
| Nav bar height | 56px | 44px + large title area |

---

## Color System Comparison

| Purpose | Material | Cupertino |
|---------|---------|-----------|
| Primary | `colorScheme.primary` | `CupertinoColors.activeBlue` |
| Error/Destructive | `colorScheme.error` | `CupertinoColors.destructiveRed` |
| Background | `colorScheme.surface` | `CupertinoColors.systemBackground` |
| Grouped background | `colorScheme.surfaceVariant` | `CupertinoColors.systemGroupedBackground` |
| Primary text | `colorScheme.onSurface` | `CupertinoColors.label` |
| Secondary text | `colorScheme.onSurfaceVariant` | `CupertinoColors.secondaryLabel` |
| Divider | `colorScheme.outlineVariant` | `CupertinoColors.separator` |
| Success | `Colors.green` | `CupertinoColors.activeGreen` |
| Disabled | `Colors.grey` | `CupertinoColors.systemGrey` |

**Important:** Cupertino colors are dynamic — they adapt to light/dark mode automatically.
Always use `.resolveFrom(context)` when using them in widgets.

---

## Icon Mapping (Most Common)

| Action | Material Icon | Cupertino Icon |
|--------|-------------|---------------|
| Add | `Icons.add` | `CupertinoIcons.add` |
| Back | `Icons.arrow_back` | `CupertinoIcons.back` |
| Forward/Chevron | `Icons.chevron_right` | `CupertinoIcons.chevron_forward` |
| Delete | `Icons.delete` | `CupertinoIcons.trash` |
| Settings | `Icons.settings` | `CupertinoIcons.gear` |
| Search | `Icons.search` | `CupertinoIcons.search` |
| Share | `Icons.share` | `CupertinoIcons.share` |
| Edit | `Icons.edit` | `CupertinoIcons.pencil` |
| Check | `Icons.check` | `CupertinoIcons.checkmark` |
| Close | `Icons.close` | `CupertinoIcons.xmark` |
| Info | `Icons.info` | `CupertinoIcons.info` |
| Warning | `Icons.warning` | `CupertinoIcons.exclamationmark_triangle` |
| List | `Icons.list` | `CupertinoIcons.list_bullet` |
| Notification | `Icons.notifications` | `CupertinoIcons.bell` |
| Dark mode | `Icons.dark_mode` | `CupertinoIcons.moon` |
| Person | `Icons.person` | `CupertinoIcons.person` |
| Home | `Icons.home` | `CupertinoIcons.house` |
