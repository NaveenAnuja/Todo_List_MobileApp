const express = require('express');
const router = express.Router();
const controller = require('../controllers/todoController');


router.get('/getAll', controller.getTodos);
router.get('/getById/:id', controller.getTodo);
router.post('/create', controller.createTodo);
router.put('/update/:id', controller.updateTodo);
router.delete('/delete/:id', controller.deleteTodo);
router.get('/searchByTitle/:title',controller.searchTodos);

module.exports = router;