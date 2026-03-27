import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../ui_mode/ui_mode_controller.dart';
import '../widgets/mode_toggle.dart';

class NavigationDemoScreen extends StatelessWidget {
  const NavigationDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    final content = ios ? _buildCupertino(context) : _buildMaterial(context);
    return WithModeToggle(child: content);
  }

  Widget _buildCupertino(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Navigation'),
          ),
          SliverSafeArea(
            top: false,
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),

                // Info banner
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemBlue.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        CupertinoIcons.hand_draw,
                        color: CupertinoColors.activeBlue,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'iOS mode: pages slide in from the right. '
                          'Swipe from the left edge to go back interactively!',
                          style: TextStyle(
                            fontSize: 14,
                            color: CupertinoColors.secondaryLabel
                                .resolveFrom(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                _iosSectionHeader(context, 'PAGE TRANSITIONS'),
                _iosGroupedContainer(
                  context,
                  children: [
                    _iosNavItem(
                      context,
                      icon: CupertinoIcons.arrow_right_circle,
                      label: 'Push Page (Cupertino)',
                      subtitle: 'Slides in from right with swipe-back',
                      onTap: () {
                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (_) => const _DemoDestination(
                              title: 'Cupertino Push',
                              message:
                                  'This page slid in from the right using CupertinoPageRoute.\n\n'
                                  'Swipe from the left edge to go back — '
                                  'this is the native iOS interactive pop gesture.',
                              isIos: true,
                            ),
                          ),
                        );
                      },
                    ),
                    _iosDivider(context),
                    _iosNavItem(
                      context,
                      icon: CupertinoIcons.arrow_up_circle,
                      label: 'Modal Page',
                      subtitle: 'Slides up from bottom',
                      onTap: () {
                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            fullscreenDialog: true,
                            builder: (_) => const _DemoDestination(
                              title: 'Modal Page',
                              message:
                                  'This page slides up from the bottom as a full-screen modal.\n\n'
                                  'This is the standard iOS pattern for presenting new content.',
                              isIos: true,
                            ),
                          ),
                        );
                      },
                    ),
                    _iosDivider(context),
                    _iosNavItem(
                      context,
                      icon: CupertinoIcons.layers,
                      label: 'Nested Push (3 levels)',
                      subtitle: 'Demonstrates back stack',
                      onTap: () => _pushNestedCupertino(context, 1),
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  void _pushNestedCupertino(BuildContext context, int level) {
    if (level > 3) return;

    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (_) => _NestedPage(
          level: level,
          isIos: true,
          onPushNext: (ctx) => _pushNestedCupertino(ctx, level + 1),
        ),
      ),
    );
  }

  void _pushNestedMaterial(BuildContext context, int level) {
    if (level > 3) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _NestedPage(
          level: level,
          isIos: false,
          onPushNext: (ctx) => _pushNestedMaterial(ctx, level + 1),
        ),
      ),
    );
  }

  Widget _iosSectionHeader(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: CupertinoColors.secondaryLabel.resolveFrom(context),
        ),
      ),
    );
  }

  Widget _iosGroupedContainer(
    BuildContext context, {
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground.resolveFrom(context),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(children: children),
    );
  }

  Widget _iosDivider(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 56),
      child: Container(
        height: 0.5,
        color: CupertinoColors.separator.resolveFrom(context),
      ),
    );
  }

  Widget _iosNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      onPressed: onTap,
      child: Row(
        children: [
          Icon(icon, size: 24, color: CupertinoColors.activeBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 17,
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color:
                        CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            CupertinoIcons.chevron_forward,
            size: 16,
            color: CupertinoColors.systemGrey3.resolveFrom(context),
          ),
        ],
      ),
    );
  }

  // ── Material Mode ──

  Widget _buildMaterial(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation')),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          // Info banner
          Card(
            color: Colors.blue.shade50,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Material mode: pages use standard Material transitions. '
                      'No swipe-back gesture — use the back button.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Page Transitions',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),

          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const _DemoDestination(
                    title: 'Material Push',
                    message:
                        'This page uses MaterialPageRoute — the standard Flutter transition.\n\n'
                        'There is no swipe-back gesture. '
                        'You must use the back button to navigate back.',
                    isIos: false,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Push Page (Material)'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(double.infinity, 52),
              alignment: Alignment.centerLeft,
            ),
          ),

          const SizedBox(height: 8),

          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  fullscreenDialog: true,
                  builder: (_) => const _DemoDestination(
                    title: 'Modal Page',
                    message:
                        'This page was pushed as a fullscreenDialog.\n\n'
                        'In Material mode, the close icon appears instead of a back arrow.',
                    isIos: false,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.arrow_upward),
            label: const Text('Modal Page'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(double.infinity, 52),
              alignment: Alignment.centerLeft,
            ),
          ),

          const SizedBox(height: 8),

          FilledButton.tonalIcon(
            onPressed: () => _pushNestedMaterial(context, 1),
            icon: const Icon(Icons.layers),
            label: const Text('Nested Push (3 levels)'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(double.infinity, 52),
              alignment: Alignment.centerLeft,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Shared destination pages ──

class _DemoDestination extends StatelessWidget {
  final String title;
  final String message;
  final bool isIos;

  const _DemoDestination({
    required this.title,
    required this.message,
    required this.isIos,
  });

  @override
  Widget build(BuildContext context) {
    if (isIos) {
      return CupertinoPageScaffold(
        backgroundColor: CupertinoColors.systemGroupedBackground,
        navigationBar: CupertinoNavigationBar(
          middle: Text(title),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemBackground
                        .resolveFrom(context),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    message,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: CupertinoColors.activeGreen.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        CupertinoIcons.checkmark_circle,
                        color: CupertinoColors.activeGreen,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Try swiping from the left edge to go back!',
                          style: TextStyle(
                            color: CupertinoColors.activeGreen,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  message,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: Colors.orange.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber, color: Colors.orange),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'No swipe-back gesture in Material mode. '
                        'Use the back button.',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NestedPage extends StatelessWidget {
  final int level;
  final bool isIos;
  final void Function(BuildContext) onPushNext;

  const _NestedPage({
    required this.level,
    required this.isIos,
    required this.onPushNext,
  });

  @override
  Widget build(BuildContext context) {
    final title = 'Level $level';
    final canGoDeeper = level < 3;

    if (isIos) {
      return CupertinoPageScaffold(
        backgroundColor: CupertinoColors.systemGroupedBackground,
        navigationBar: CupertinoNavigationBar(middle: Text(title)),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  CupertinoIcons.layers_alt,
                  size: 64,
                  color: CupertinoColors.activeBlue.withAlpha(
                    (255 * (0.3 + level * 0.23)).round().clamp(0, 255),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Navigation Level $level',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Swipe back to return to level ${level - 1 == 0 ? "root" : level - 1}',
                  style: const TextStyle(color: CupertinoColors.systemGrey),
                ),
                const SizedBox(height: 24),
                if (canGoDeeper)
                  CupertinoButton.filled(
                    onPressed: () => onPushNext(context),
                    child: Text('Go to Level ${level + 1}'),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    decoration: BoxDecoration(
                      color: CupertinoColors.activeGreen.withAlpha(25),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Deepest level! Swipe back through all levels.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: CupertinoColors.activeGreen),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.layers,
              size: 64,
              color: Theme.of(context).colorScheme.primary.withAlpha(
                    (255 * (0.3 + level * 0.23)).round().clamp(0, 255),
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              'Navigation Level $level',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Use back button to return',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            if (canGoDeeper)
              FilledButton(
                onPressed: () => onPushNext(context),
                child: Text('Go to Level ${level + 1}'),
              )
            else
              Card(
                color: Colors.green.shade50,
                margin: const EdgeInsets.symmetric(horizontal: 32),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Deepest level! Use back button to navigate back.',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
