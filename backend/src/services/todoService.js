const Todo = require('../models/Todo');

const getAllTodos = async () => {
  return await Todo.find().sort({ createdAt: -1 });
};

const getTodoById = async (id) => {
  return await Todo.findById(id);
};

const createTodo = async (data) => {
  const todo = new Todo(data);
  return await todo.save();
};

const updateTodo = async (id, data) => {
  return await Todo.findByIdAndUpdate(id, data, {
    new: true,
    runValidators: true,
  });
};

const deleteTodo = async (id) => {
  return await Todo.findByIdAndDelete(id);
};

const searchTodos = async (title) => {
  if (!title) {
    return await Todo.find();
  }

  return await Todo.find({
    title: { $regex: title, $options: "i" }
  });
};

module.exports = {
  getAllTodos,
  getTodoById,
  createTodo,
  updateTodo,
  deleteTodo,
  searchTodos,
};
