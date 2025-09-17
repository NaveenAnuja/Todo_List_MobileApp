const todoService = require('../services/todoService');

const getTodos = async (req, res, next) => {
    try {
        const todos = await todoService.getAllTodos();
        res.json(todos);
    } catch (err) {
        next(err);
    }
};

const getTodo = async (req, res, next) => {
    try {
        const todo = await todoService.getTodoById(req.params.id);
        if (!todo) return res.status(404).json({ message: 'Todo not found' });
        res.json(todo);
    } catch (err) {
        next(err);
    }
};

const createTodo = async (req, res, next) => {
    try {
        const saved = await todoService.createTodo(req.body);
        res.status(201).json(saved);
    } catch (err) {
        next(err);
    }
};

const updateTodo = async (req, res, next) => {
    try {
        const updated = await todoService.updateTodo(req.params.id, req.body);
        if (!updated) return res.status(404).json({ message: 'Todo not found' });
        res.json({ message: 'Todo updated' });
    } catch (err) {
        next(err);
    }
};

const deleteTodo = async (req, res, next) => {
    try {
        const deleted = await todoService.deleteTodo(req.params.id);
        if (!deleted) return res.status(404).json({ message: "Todo not found" });
        res.json({ message: "Todo deleted" });
    } catch (err) {
        next(err);
    }
};

const searchTodos = async (req, res, next) => {
  try {
    const { title } = req.params; 
    const todos = await todoService.searchTodos(title);
    res.json(todos);
  } catch (err) {
    next(err);
  }
};

module.exports = {
    getTodos,
    getTodo,
    createTodo,
    updateTodo,
    deleteTodo,
    searchTodos,
};
