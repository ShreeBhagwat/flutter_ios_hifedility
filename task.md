# Todo iOS Fidelity Demo App
# task.md

## Goal

Create a Flutter demo application to showcase the difference between:

1. Normal Flutter App (default Material behavior)
2. High-Fidelity iOS Flutter App (platform-aware, native feeling)

The app must have a toggle that switches between both modes in runtime.

This app will be used for conference talks to demonstrate why Flutter apps sometimes do not feel native on iOS and how to fix it.

The difference between both modes must be clearly visible in:

- Navigation
- Animation
- Scroll physics
- Dialogs
- Typography
- Spacing
- SafeArea handling
- Gestures
- Cupertino vs Material widgets
- Page transitions
- Modal sheets
- List style
- Switch style
- Padding and layout density


--------------------------------------------

## App Name

TodoFlow Demo

Subtitle:
Normal Flutter vs High-Fidelity iOS Flutter


--------------------------------------------

## Core Concept

The app has a global toggle:

Use iOS Fidelity Mode = true / false

When OFF:
App behaves like normal Flutter (Material)

When ON:
App behaves like high fidelity iOS app


--------------------------------------------

## Architecture

Use clean structure.

lib/
 ├ core/
 ├ config/
 ├ ui_mode/
 ├ screens/
 ├ widgets/
 ├ material_ui/
 ├ cupertino_ui/
 ├ main.dart


--------------------------------------------

## UI Mode Controller

Create global state:

class UiModeController {
  bool iosMode;
}

Use Riverpod / Provider / ValueNotifier

This controls the entire UI.


--------------------------------------------

## Root App Behavior

if iosMode == false

→ MaterialApp
→ ThemeData
→ Default transitions

if iosMode == true

→ CupertinoApp
→ CupertinoTheme
→ CupertinoPageRoute


--------------------------------------------

## Required Screens

1. Todo List Screen
2. Add Todo Screen
3. Todo Details Screen
4. Settings Screen
5. Dialog Demo Screen
6. Navigation Demo Screen


--------------------------------------------

## Screen 1 — Todo List Screen

Purpose:
Show list style difference

Normal mode:

- AppBar
- ListTile
- FloatingActionButton
- Default scroll physics
- Default padding

iOS mode:

- Large title navigation
- CupertinoNavigationBar
- iOS grouped list
- BouncingScrollPhysics
- Correct iOS spacing
- SafeArea
- iOS style add button


Must show difference in:

- title size
- padding
- list density
- scroll bounce
- navigation animation


--------------------------------------------

## Screen 2 — Add Todo Screen

Normal:

- TextField
- ElevatedButton
- Scaffold
- Material dialog

iOS:

- CupertinoTextField
- CupertinoButton
- Keyboard safe area
- iOS modal sheet
- Cupertino navigation

Must show difference in:

- keyboard padding
- modal animation
- button style
- text field style


--------------------------------------------

## Screen 3 — Todo Details Screen

Normal:

- Default push animation
- Material app bar

iOS:

- CupertinoPageRoute
- Swipe back gesture
- Large title collapse
- Smooth animation

Must demonstrate:

Swipe back works only in iOS mode


--------------------------------------------

## Screen 4 — Settings Screen

Very important screen

Normal:

- ListTile
- SwitchListTile
- Divider
- Default layout

iOS:

- Grouped list
- Section headers
- CupertinoSwitch
- Chevron arrows
- Correct spacing

Must look like iPhone Settings


--------------------------------------------

## Screen 5 — Dialog Demo Screen

Buttons:

Show Dialog
Show Bottom Sheet
Show Action Sheet

Normal:

showDialog
showModalBottomSheet

iOS:

CupertinoAlertDialog
CupertinoActionSheet
CupertinoModalPopup

Must show animation difference


--------------------------------------------

## Screen 6 — Navigation Demo Screen

Push screen

Normal:

Material transition

iOS:

Cupertino transition
Swipe back
Interactive gesture

Must clearly show animation difference


--------------------------------------------

## Scroll Behavior

Normal:

ClampingScrollPhysics

iOS:

BouncingScrollPhysics


--------------------------------------------

## Typography Rules

Normal:

Default font
Default size

iOS:

SF style font
Larger titles
More spacing
Less dense layout


--------------------------------------------

## Safe Area Rules

Normal:

Scaffold handles

iOS:

Manual SafeArea
Correct bottom padding
Correct top inset


--------------------------------------------

## Gesture Rules

iOS mode must support:

Swipe back
Interactive pop
Bounce scroll
Smooth animation


--------------------------------------------

## Toggle UI

Top of Settings screen:

Switch:
Use iOS Fidelity Mode

Changing toggle must rebuild app


--------------------------------------------

## Important Rule

Do NOT mix Cupertino and Material randomly.

Normal mode → only Material
iOS mode → only Cupertino style


--------------------------------------------

## Optional Demo Features (good for talk)

Hero animation difference
Pull to refresh
Modal sheet
Keyboard animation
Blur background
Large titles collapse


--------------------------------------------

## Talk Demo Flow

1 Show Normal mode
2 Show problems
3 Enable iOS mode
4 Show improvements
5 Explain changes


--------------------------------------------

## Expected Result

Audience must clearly see:

"This looks like Flutter"
"This feels like iOS"


--------------------------------------------

