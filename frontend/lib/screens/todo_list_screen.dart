import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/todo_provider.dart';
import '../widgets/todo_item.dart';
import 'add_edit_todo_screen.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({Key? key}) : super(key: key);

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      Provider.of<TodoProvider>(
        context,
        listen: false,
      ).searchTodos(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openAddTodo() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEditTodoScreen()),
    );
    if (result == true) {
      // The state is managed by the provider, so we don't need to call _loadTodos()
      // The provider will notify listeners upon a successful add/update.
    }
  }

  void _openEditTodo(todo) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditTodoScreen(todo: todo)),
    );
    if (result == true) {
      // The state is managed by the provider, so no need to reload.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: TextField(
              controller: _searchController,
              cursorColor: Colors.white,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 16.0,
                        ),
                        onPressed: () => _searchController.clear(),
                      )
                    : null,
                hintText: 'Search...',
                hintStyle: const TextStyle(color: Colors.white70),
                filled: true,
                fillColor: Colors.teal.shade700,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 16.0,
                ),
              ),
            ),
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Consumer<TodoProvider>(
        builder: (context, todoProvider, child) {
          if (todoProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (todoProvider.errorMessage.isNotEmpty) {
            return Center(child: Text('Error: ${todoProvider.errorMessage}'));
          }

          final todos = todoProvider.filteredTodos;

          if (todos.isEmpty) {
            return const Center(child: Text('No matching todos found.'));
          }

          return RefreshIndicator(
            onRefresh: todoProvider.fetchTodos,
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return TodoItem(
                  todo: todo,
                  onToggle: () {
                    final updatedTodo = todo.copyWith(
                      completed: !todo.completed,
                    );
                    todoProvider.updateTodo(updatedTodo);
                  },
                  onEdit: () => _openEditTodo(todo),
                  onDelete: () => todoProvider.deleteTodo(todo.id!),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: _openAddTodo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
