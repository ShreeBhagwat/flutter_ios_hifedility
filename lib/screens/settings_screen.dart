import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../ui_mode/ui_mode_controller.dart';
import '../widgets/mode_toggle.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _haptics = true;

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
            largeTitle: Text('Settings'),
          ),
          SliverSafeArea(
            top: false,
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),

                // Mode Toggle — most important
                _iosSectionHeader('APP MODE'),
                _iosGroupedContainer(
                  children: [
                    _iosSwitchRow(
                      icon: CupertinoIcons.device_phone_portrait,
                      iconColor: CupertinoColors.activeBlue,
                      label: 'iOS Fidelity Mode',
                      value: UiModeController.instance.iosMode,
                      onChanged: (v) {
                        UiModeController.instance.iosMode = v;
                      },
                    ),
                  ],
                ),
                _iosSectionFooter(
                  'When enabled, the app uses native iOS design patterns: '
                  'Cupertino widgets, bouncing scroll, swipe-back gestures, '
                  'and proper iOS typography.',
                ),

                const SizedBox(height: 24),

                // General settings
                _iosSectionHeader('GENERAL'),
                _iosGroupedContainer(
                  children: [
                    _iosSwitchRow(
                      icon: CupertinoIcons.bell,
                      iconColor: CupertinoColors.systemRed,
                      label: 'Notifications',
                      value: _notifications,
                      onChanged: (v) => setState(() => _notifications = v),
                    ),
                    _iosDivider(),
                    _iosSwitchRow(
                      icon: CupertinoIcons.moon,
                      iconColor: CupertinoColors.systemIndigo,
                      label: 'Dark Mode',
                      value: _darkMode,
                      onChanged: (v) => setState(() => _darkMode = v),
                    ),
                    _iosDivider(),
                    _iosSwitchRow(
                      icon: CupertinoIcons.waveform,
                      iconColor: CupertinoColors.systemOrange,
                      label: 'Haptic Feedback',
                      value: _haptics,
                      onChanged: (v) => setState(() => _haptics = v),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // About section
                _iosSectionHeader('ABOUT'),
                _iosGroupedContainer(
                  children: [
                    _iosInfoRow('App', 'TodoFlow Demo'),
                    _iosDivider(),
                    _iosInfoRow('Version', '1.0.0'),
                    _iosDivider(),
                    _iosInfoRow('Framework', 'Flutter'),
                    _iosDivider(),
                    _iosInfoRow('Purpose', 'Conference Demo'),
                  ],
                ),

                const SizedBox(height: 24),

                // Comparison info
                _iosSectionHeader('MODE COMPARISON'),
                _iosGroupedContainer(
                  children: [
                    _iosComparisonRow(
                      'Navigation',
                      'AppBar',
                      'CupertinoNavigationBar',
                    ),
                    _iosDivider(),
                    _iosComparisonRow(
                      'Scroll',
                      'Clamping',
                      'Bouncing',
                    ),
                    _iosDivider(),
                    _iosComparisonRow(
                      'Dialogs',
                      'Material',
                      'Cupertino',
                    ),
                    _iosDivider(),
                    _iosComparisonRow(
                      'Transitions',
                      'Fade/Slide up',
                      'Slide from right',
                    ),
                    _iosDivider(),
                    _iosComparisonRow(
                      'Back gesture',
                      'None',
                      'Swipe back',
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

  Widget _iosSectionHeader(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: CupertinoColors.secondaryLabel.resolveFrom(context),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _iosSectionFooter(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 6, right: 20),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: CupertinoColors.secondaryLabel.resolveFrom(context),
        ),
      ),
    );
  }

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

  Widget _iosDivider() {
    return Padding(
      padding: const EdgeInsets.only(left: 56),
      child: Container(
        height: 0.5,
        color: CupertinoColors.separator.resolveFrom(context),
      ),
    );
  }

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
            width: 30,
            height: 30,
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

  Widget _iosInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 17)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              color: CupertinoColors.systemGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _iosComparisonRow(String feature, String material, String cupertino) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            feature,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemGrey5.resolveFrom(context),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  material,
                  style: TextStyle(
                    fontSize: 13,
                    color:
                        CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  CupertinoIcons.arrow_right,
                  size: 14,
                  color: CupertinoColors.systemGrey,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: CupertinoColors.activeBlue.withAlpha(25),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  cupertino,
                  style: const TextStyle(
                    fontSize: 13,
                    color: CupertinoColors.activeBlue,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMaterial(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        children: [
          // Mode toggle
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.phone_iphone,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'iOS Fidelity Mode',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Switch(
                      value: UiModeController.instance.iosMode,
                      onChanged: (v) {
                        UiModeController.instance.iosMode = v;
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Switch between Material (default Flutter) and '
                  'high-fidelity iOS mode.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),

          const Divider(),

          // General settings
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
            child: Text(
              'General',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_outlined),
            title: const Text('Notifications'),
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark Mode'),
            value: _darkMode,
            onChanged: (v) => setState(() => _darkMode = v),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.vibration),
            title: const Text('Haptic Feedback'),
            value: _haptics,
            onChanged: (v) => setState(() => _haptics = v),
          ),

          const Divider(),

          // About
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
            child: Text(
              'About',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          const ListTile(
            title: Text('App'),
            trailing: Text('TodoFlow Demo'),
          ),
          const ListTile(
            title: Text('Version'),
            trailing: Text('1.0.0'),
          ),
          const ListTile(
            title: Text('Framework'),
            trailing: Text('Flutter'),
          ),

          const Divider(),

          // Comparison table
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
            child: Text(
              'Mode Comparison',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          _materialComparisonRow('Navigation', 'AppBar', 'CupertinoNav'),
          _materialComparisonRow('Scroll', 'Clamping', 'Bouncing'),
          _materialComparisonRow('Dialogs', 'Material', 'Cupertino'),
          _materialComparisonRow('Transitions', 'Fade/Up', 'Slide right'),
          _materialComparisonRow('Back gesture', 'None', 'Swipe back'),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _materialComparisonRow(
    String feature,
    String material,
    String cupertino,
  ) {
    return ListTile(
      dense: true,
      title: Text(feature),
      subtitle: Row(
        children: [
          Chip(
            label: Text(material, style: const TextStyle(fontSize: 11)),
            visualDensity: VisualDensity.compact,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Icon(Icons.arrow_forward, size: 14),
          ),
          Chip(
            label: Text(cupertino, style: const TextStyle(fontSize: 11)),
            visualDensity: VisualDensity.compact,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          ),
        ],
      ),
    );
  }
}
