class Todo {
  final String id;
  final String title;
  final String description;
  final String category;
  bool isCompleted;
  final DateTime createdAt;

  Todo({
    required this.id,
    required this.title,
    this.description = '',
    this.category = 'General',
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}

class TodoStore {
  static final TodoStore instance = TodoStore._();
  TodoStore._();

  final List<Todo> _todos = [
    Todo(
      id: '1',
      title: 'Buy groceries',
      description: 'Milk, eggs, bread, fruits, and vegetables for the week.',
      category: 'Shopping',
    ),
    Todo(
      id: '2',
      title: 'Prepare conference talk',
      description: 'Finalize slides and demo app for Flutter iOS fidelity talk.',
      category: 'Work',
      isCompleted: true,
    ),
    Todo(
      id: '3',
      title: 'Morning run',
      description: '5km run around the park. Stretch before and after.',
      category: 'Health',
    ),
    Todo(
      id: '4',
      title: 'Read Flutter docs',
      description: 'Review Cupertino widgets and platform-adaptive design.',
      category: 'Learning',
    ),
    Todo(
      id: '5',
      title: 'Fix navigation bug',
      description: 'The back swipe gesture is not working correctly on iOS.',
      category: 'Work',
    ),
    Todo(
      id: '6',
      title: 'Call dentist',
      description: 'Schedule annual checkup appointment.',
      category: 'Personal',
    ),
  ];

  List<Todo> get todos => List.unmodifiable(_todos);

  void add(Todo todo) => _todos.insert(0, todo);

  void remove(String id) => _todos.removeWhere((t) => t.id == id);

  void toggleComplete(String id) {
    final todo = _todos.firstWhere((t) => t.id == id);
    todo.isCompleted = !todo.isCompleted;
  }
}
