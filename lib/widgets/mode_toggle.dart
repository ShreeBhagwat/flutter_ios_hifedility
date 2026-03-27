import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../ui_mode/ui_mode_controller.dart';

/// A compact floating toggle pill that switches between Material and iOS mode.
/// Designed to be overlaid on every screen for live demo purposes.
class ModeToggle extends StatelessWidget {
  const ModeToggle({super.key, this.onChanged});

  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    return SafeArea(
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12, left: 12),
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
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(40),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    ios ? Icons.android : CupertinoIcons.device_phone_portrait,
                    size: 16,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    ios ? 'Android' : 'iOS',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.swap_horiz,
                    size: 14,
                    color: Colors.white.withAlpha(180),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Wraps any screen with the floating mode toggle overlay.
class WithModeToggle extends StatelessWidget {
  final Widget child;
  final VoidCallback? onChanged;

  const WithModeToggle({super.key, required this.child, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned(
          bottom: 0,
          left: 0,
          child: ModeToggle(onChanged: onChanged),
        ),
      ],
    );
  }
}
