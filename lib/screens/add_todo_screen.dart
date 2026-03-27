import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../ui_mode/ui_mode_controller.dart';
import '../widgets/mode_toggle.dart';

class AddTodoScreen extends StatefulWidget {
  final VoidCallback onAdded;

  const AddTodoScreen({super.key, required this.onAdded});

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String _category = 'General';

  final _categories = [
    'General',
    'Work',
    'Shopping',
    'Health',
    'Learning',
    'Personal',
  ];

  void _save() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      _showEmptyWarning();
      return;
    }

    TodoStore.instance.add(Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: _descController.text.trim(),
      category: _category,
    ));

    widget.onAdded();
    Navigator.pop(context);
  }

  void _showEmptyWarning() {
    final ios = UiModeController.instance.iosMode;
    if (ios) {
      showCupertinoDialog(
        context: context,
        builder: (dialogContext) => CupertinoAlertDialog(
          title: const Text('Missing Title'),
          content: const Text('Please enter a title for your todo.'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Missing Title'),
          content: const Text('Please enter a title for your todo.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    final content = ios ? _buildCupertino(context) : _buildMaterial(context);
    return WithModeToggle(child: content);
  }

  Widget _buildCupertino(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Add Todo'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _save,
          child: const Text(
            'Save',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      child: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 20),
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
            ),
            CupertinoFormSection.insetGrouped(
              header: const Text('CATEGORY'),
              children: _categories.map((cat) {
                return GestureDetector(
                  onTap: () => setState(() => _category = cat),
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Text(
                          cat,
                          style: const TextStyle(fontSize: 17),
                        ),
                        const Spacer(),
                        if (_category == cat)
                          const Icon(
                            CupertinoIcons.checkmark,
                            color: CupertinoColors.activeBlue,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterial(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Todo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: _categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _category = v);
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.add),
              label: const Text('Add Todo'),
            ),
          ],
        ),
      ),
    );
  }
}
