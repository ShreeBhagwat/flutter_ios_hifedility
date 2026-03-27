import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../ui_mode/ui_mode_controller.dart';
import '../widgets/mode_toggle.dart';

class TodoDetailsScreen extends StatefulWidget {
  final Todo todo;
  final VoidCallback onChanged;

  const TodoDetailsScreen({
    super.key,
    required this.todo,
    required this.onChanged,
  });

  @override
  State<TodoDetailsScreen> createState() => _TodoDetailsScreenState();
}

class _TodoDetailsScreenState extends State<TodoDetailsScreen> {
  void _toggleComplete() {
    TodoStore.instance.toggleComplete(widget.todo.id);
    widget.onChanged();
    setState(() {});
  }

  void _deleteTodo() {
    final ios = UiModeController.instance.iosMode;

    final navigator = Navigator.of(context);

    if (ios) {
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
              onPressed: () {
                TodoStore.instance.remove(widget.todo.id);
                widget.onChanged();
                Navigator.pop(dialogContext); // close dialog
                navigator.pop(); // go back
              },
            ),
          ],
        ),
      );
    } else {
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
              onPressed: () {
                TodoStore.instance.remove(widget.todo.id);
                widget.onChanged();
                Navigator.pop(dialogContext);
                navigator.pop();
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      );
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;
    final todo = widget.todo;

    final content =
        ios ? _buildCupertino(context, todo) : _buildMaterial(context, todo);
    return WithModeToggle(child: content);
  }

  Widget _buildCupertino(BuildContext context, Todo todo) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Details'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _deleteTodo,
          child: const Icon(
            CupertinoIcons.trash,
            color: CupertinoColors.destructiveRed,
            size: 22,
          ),
        ),
      ),
      child: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 20),
            CupertinoFormSection.insetGrouped(
              children: [
                _iosDetailRow('Title', todo.title),
                _iosDetailRow('Category', todo.category),
                _iosDetailRow('Created', _formatDate(todo.createdAt)),
              ],
            ),
            if (todo.description.isNotEmpty)
              CupertinoFormSection.insetGrouped(
                header: const Text('DESCRIPTION'),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      todo.description,
                      style: TextStyle(
                        fontSize: 16,
                        color: CupertinoColors.label.resolveFrom(context),
                      ),
                    ),
                  ),
                ],
              ),
            CupertinoFormSection.insetGrouped(
              header: const Text('STATUS'),
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Completed', style: TextStyle(fontSize: 17)),
                      CupertinoSwitch(
                        value: todo.isCompleted,
                        onChanged: (_) => _toggleComplete(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _iosInfoBanner(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iosDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 17)),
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

  Widget _iosInfoBanner(BuildContext context) {
    return Container(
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
              'Swipe from the left edge to go back — iOS native gesture!',
              style: TextStyle(
                fontSize: 14,
                color: CupertinoColors.secondaryLabel.resolveFrom(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMaterial(BuildContext context, Todo todo) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: _deleteTodo,
          ),
        ],
      ),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    todo.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Chip(label: Text(todo.category)),
                  const SizedBox(height: 8),
                  Text(
                    'Created: ${_formatDate(todo.createdAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          if (todo.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Description',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(todo.description),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Completed'),
            value: todo.isCompleted,
            onChanged: (_) => _toggleComplete(),
          ),
          const SizedBox(height: 16),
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
                      'In Material mode, back navigation uses the back button — no swipe gesture.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
