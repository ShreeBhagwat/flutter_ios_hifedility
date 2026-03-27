import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../ui_mode/ui_mode_controller.dart';
import '../widgets/mode_toggle.dart';
import 'add_todo_screen.dart';
import 'todo_details_screen.dart';
import 'settings_screen.dart';
import 'dialog_demo_screen.dart';
import '../screens/navigation_demo_screen.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  int _selectedTab = 0;

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;

    final screens = [
      _TodoListBody(onRefresh: _refresh),
      const DialogDemoScreen(),
      const NavigationDemoScreen(),
      const SettingsScreen(),
    ];

    if (ios) {
      return CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          currentIndex: _selectedTab,
          onTap: (i) => setState(() => _selectedTab = i),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.list_bullet),
              label: 'Todos',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.bubble_left_bubble_right),
              label: 'Dialogs',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.arrow_right_arrow_left),
              label: 'Navigation',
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
      );
    }

    return Scaffold(
      body: screens[_selectedTab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (i) => setState(() => _selectedTab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.list),
            label: 'Todos',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Dialogs',
          ),
          NavigationDestination(
            icon: Icon(Icons.swap_horiz),
            label: 'Navigation',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class _TodoListBody extends StatefulWidget {
  final VoidCallback onRefresh;

  const _TodoListBody({required this.onRefresh});

  @override
  State<_TodoListBody> createState() => _TodoListBodyState();
}

class _TodoListBodyState extends State<_TodoListBody> {
  void _openAddTodo() async {
    final ios = UiModeController.instance.iosMode;

    if (ios) {
      await showCupertinoModalPopup(
        context: context,
        builder: (_) => AddTodoScreen(onAdded: () {
          setState(() {});
          widget.onRefresh();
        }),
      );
    } else {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddTodoScreen(onAdded: () {
            setState(() {});
            widget.onRefresh();
          }),
        ),
      );
    }
  }

  void _openDetails(Todo todo) {
    final ios = UiModeController.instance.iosMode;

    if (ios) {
      Navigator.push(
        context,
        CupertinoPageRoute(
          builder: (_) => TodoDetailsScreen(
            todo: todo,
            onChanged: () => setState(() {}),
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TodoDetailsScreen(
            todo: todo,
            onChanged: () => setState(() {}),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ios = UiModeController.instance.iosMode;
    final todos = TodoStore.instance.todos;

    if (ios) {
      return WithModeToggle(child: CupertinoPageScaffold(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            CupertinoSliverNavigationBar(
              largeTitle: const Text('Todos'),
              trailing: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: _openAddTodo,
                child: const Icon(CupertinoIcons.add),
              ),
            ),
            if (todos.isEmpty)
              const SliverFillRemaining(
                child: Center(
                  child: Text(
                    'No todos yet.\nTap + to add one.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: CupertinoColors.systemGrey,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            else
              SliverSafeArea(
                top: false,
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final todo = todos[index];
                      return _IosTodoTile(
                        todo: todo,
                        onTap: () => _openDetails(todo),
                        onToggle: () {
                          TodoStore.instance.toggleComplete(todo.id);
                          setState(() {});
                        },
                        showDivider: index < todos.length - 1,
                      );
                    },
                    childCount: todos.length,
                  ),
                ),
              ),
          ],
        ),
      ));
    }

    // Material mode
    return WithModeToggle(child: Scaffold(
      appBar: AppBar(
        title: const Text('Todos'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTodo,
        child: const Icon(Icons.add),
      ),
      body: todos.isEmpty
          ? const Center(
              child: Text(
                'No todos yet.\nTap + to add one.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              physics: const ClampingScrollPhysics(),
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return ListTile(
                  leading: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (_) {
                      TodoStore.instance.toggleComplete(todo.id);
                      setState(() {});
                    },
                  ),
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  subtitle: Text(todo.category),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _openDetails(todo),
                );
              },
            ),
    ));
  }
}

class _IosTodoTile extends StatelessWidget {
  final Todo todo;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final bool showDivider;

  const _IosTodoTile({
    required this.todo,
    required this.onTap,
    required this.onToggle,
    required this.showDivider,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: onToggle,
                    child: Container(
                      width: 24,
                      height: 24,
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
                            : CupertinoColors.systemBackground
                                .resolveFrom(context),
                      ),
                      child: todo.isCompleted
                          ? const Icon(
                              CupertinoIcons.checkmark,
                              size: 14,
                              color: CupertinoColors.white,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title,
                          style: TextStyle(
                            fontSize: 17,
                            decoration: todo.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            color: todo.isCompleted
                                ? CupertinoColors.systemGrey
                                : CupertinoColors.label.resolveFrom(context),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          todo.category,
                          style: TextStyle(
                            fontSize: 14,
                            color: CupertinoColors.secondaryLabel
                                .resolveFrom(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    CupertinoIcons.chevron_forward,
                    size: 18,
                    color:
                        CupertinoColors.systemGrey3.resolveFrom(context),
                  ),
                ],
              ),
            ),
            if (showDivider)
              Padding(
                padding: const EdgeInsets.only(left: 60),
                child: Container(
                  height: 0.5,
                  color: CupertinoColors.separator.resolveFrom(context),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
