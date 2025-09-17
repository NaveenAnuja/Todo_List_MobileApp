import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiService {
  static const String _baseUrl = 'http://192.168.8.101:5000/api/todos';

  // Your fetchTodos is correct based on your API response.
  Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse('$_baseUrl/getAll'));
    if (response.statusCode == 200) {
      final List<dynamic> items = jsonDecode(response.body);
      return items.map((json) => Todo.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load todos: ${response.statusCode}');
    }
  }

  Future<Todo> createTodo(Todo todo) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/create"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(todo.toJson()),
    );
    
    // DEBUGGING PRINTS
    print('CREATE status: ${response.statusCode}');
    print('CREATE body: ${response.body}');
    
    // Update the logic based on your server's response
    if (response.statusCode == 201 || response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      // Your server might return the todo object directly, without a 'todo' key.
      // Adjust this line if needed.
      return Todo.fromJson(data);
    } else {
      throw Exception('Failed to create todo: ${response.statusCode}');
    }
  }

  Future<void> updateTodo(String id, Todo todo) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/update/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(todo.toJson()),
    );
    
    // DEBUGGING PRINTS
    print('UPDATE status: ${response.statusCode}');
    print('UPDATE body: ${response.body}');

    // A 200 or 204 status code means success.
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to update todo: ${response.statusCode}');
    }
  }

  Future<void> deleteTodo(String id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/delete/$id'));
    
    // DEBUGGING PRINTS
    print('DELETE status: ${response.statusCode}');
    print('DELETE body: ${response.body}');

    // A 200 or 204 status code means success.
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete todo: ${response.statusCode}');
    }
  }

  Future<List<Todo>> searchTodos(String title) async {
    // This is already a client-side filter and doesn't call a separate API.
    final allTodos = await fetchTodos();
    return allTodos.where((todo) {
      return todo.title.toLowerCase().contains(title.toLowerCase());
    }).toList();
  }
}