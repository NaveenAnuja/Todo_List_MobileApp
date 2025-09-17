import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/api_service.dart';

class TodoProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Todo> _todos = [];
  List<Todo> _filteredTodos = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Todo> get todos => _todos;
  List<Todo> get filteredTodos => _filteredTodos;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  TodoProvider() {
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    _setLoading(true);
    _clearError();
    try {
      final fetchedTodos = await _apiService.fetchTodos();
      _todos = fetchedTodos;
      _filteredTodos = fetchedTodos;
    } catch (e) {
      _setError(e.toString()); // The error message from ApiService will be stored here
    } finally {
      _setLoading(false);
    }
  }

  Future<void> addTodo(Todo todo) async {
    _setLoading(true);
    _clearError();
    try {
      await _apiService.createTodo(todo);
      await fetchTodos(); // Refresh the list
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateTodo(Todo todo) async {
    _setLoading(true);
    _clearError();
    try {
      await _apiService.updateTodo(todo.id!, todo);
      await fetchTodos(); // Refresh the list
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteTodo(String id) async {
    _setLoading(true);
    _clearError();
    try {
      await _apiService.deleteTodo(id);
      await fetchTodos(); // Refresh the list
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  void searchTodos(String query) {
    _filteredTodos = _todos.where((todo) {
      return todo.title.toLowerCase().contains(query.toLowerCase()) ||
          todo.description.toLowerCase().contains(query.toLowerCase());
    }).toList();
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message.replaceFirst('Exception: ', ''); // Clean up the message
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = '';
  }
}