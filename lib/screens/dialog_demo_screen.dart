import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../ui_mode/ui_mode_controller.dart';
import '../widgets/mode_toggle.dart';

class DialogDemoScreen extends StatelessWidget {
  const DialogDemoScreen({super.key});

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
            largeTitle: Text('Dialogs'),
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
                        CupertinoIcons.info_circle,
                        color: CupertinoColors.activeBlue,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'These dialogs use native Cupertino style — '
                          'notice the blur, rounded corners, and animations.',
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

                _iosSectionHeader(context, 'ALERT DIALOGS'),
                _iosGroupedContainer(
                  context,
                  children: [
                    _iosButton(
                      context,
                      icon: CupertinoIcons.exclamationmark_triangle,
                      label: 'Show Alert Dialog',
                      onTap: () => _showCupertinoAlert(context),
                    ),
                    _iosDivider(context),
                    _iosButton(
                      context,
                      icon: CupertinoIcons.question_circle,
                      label: 'Show Confirmation Dialog',
                      onTap: () => _showCupertinoConfirm(context),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                _iosSectionHeader(context, 'ACTION SHEETS'),
                _iosGroupedContainer(
                  context,
                  children: [
                    _iosButton(
                      context,
                      icon: CupertinoIcons.list_bullet,
                      label: 'Show Action Sheet',
                      onTap: () => _showCupertinoActionSheet(context),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                _iosSectionHeader(context, 'MODAL SHEETS'),
                _iosGroupedContainer(
                  context,
                  children: [
                    _iosButton(
                      context,
                      icon: CupertinoIcons.arrow_up_doc,
                      label: 'Show Modal Popup',
                      onTap: () => _showCupertinoModal(context),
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

  Widget _iosButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      onPressed: onTap,
      child: Row(
        children: [
          Icon(icon, size: 22, color: CupertinoColors.activeBlue),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 17,
              color: CupertinoColors.activeBlue,
            ),
          ),
          const Spacer(),
          Icon(
            CupertinoIcons.chevron_forward,
            size: 16,
            color: CupertinoColors.systemGrey3.resolveFrom(context),
          ),
        ],
      ),
    );
  }

  void _showCupertinoAlert(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('iOS Alert'),
        content: const Text(
          'This is a native Cupertino alert dialog with blur background '
          'and smooth animations.',
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(dialogContext),
          ),
        ],
      ),
    );
  }

  void _showCupertinoConfirm(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('Delete All Todos?'),
        content: const Text(
          'This action cannot be undone. All your todos will be permanently deleted.',
        ),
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
  }

  void _showCupertinoActionSheet(BuildContext context) {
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
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Alphabetically'),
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
  }

  void _showCupertinoModal(BuildContext context) {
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
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: CupertinoColors.systemGrey4,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'iOS Modal Sheet',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'This modal slides up from the bottom with native iOS '
                  'animation. Notice the grab handle and smooth spring physics.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color:
                        CupertinoColors.secondaryLabel.resolveFrom(modalContext),
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
  }

  // ── Material Mode ──

  Widget _buildMaterial(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dialogs')),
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
                      'These dialogs use Material Design style — '
                      'notice the rectangular shapes and standard animations.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Alert Dialogs section
          Text(
            'Alert Dialogs',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _materialButton(
            context,
            icon: Icons.warning_amber_outlined,
            label: 'Show Alert Dialog',
            onTap: () => _showMaterialAlert(context),
          ),
          const SizedBox(height: 8),
          _materialButton(
            context,
            icon: Icons.help_outline,
            label: 'Show Confirmation Dialog',
            onTap: () => _showMaterialConfirm(context),
          ),

          const SizedBox(height: 24),

          // Bottom Sheets section
          Text(
            'Bottom Sheets',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _materialButton(
            context,
            icon: Icons.list,
            label: 'Show Bottom Sheet',
            onTap: () => _showMaterialBottomSheet(context),
          ),

          const SizedBox(height: 24),

          // Snackbar section
          Text(
            'Snackbar',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _materialButton(
            context,
            icon: Icons.message_outlined,
            label: 'Show Snackbar',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('This is a Material snackbar!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _materialButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return FilledButton.tonalIcon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label),
      style: FilledButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        alignment: Alignment.centerLeft,
      ),
    );
  }

  void _showMaterialAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Material Alert'),
        content: const Text(
          'This is a standard Material alert dialog. Compare this with '
          'the Cupertino style when iOS mode is enabled.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showMaterialConfirm(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete All Todos?'),
        content: const Text(
          'This action cannot be undone. All your todos will be permanently deleted.',
        ),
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
  }

  void _showMaterialBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sort Todos',
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Choose how to sort your todo list',
              style: Theme.of(sheetContext).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('By Date Created'),
              onTap: () => Navigator.pop(sheetContext),
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text('By Category'),
              onTap: () => Navigator.pop(sheetContext),
            ),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Alphabetically'),
              onTap: () => Navigator.pop(sheetContext),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
