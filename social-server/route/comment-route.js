const { Router } = require('express');
const authMiddleware = require('../middleware/auth-middleware');
const pagingMiddleware = require('../middleware/paging-middleware');
const { createComment, updateComment, deleteComment, getPostComments } = require('../controller/comment-controller');
const commentModifyMiddleware = require('../middleware/comment-modify-middleware');
const commentRouter = Router();

commentRouter.post('/', authMiddleware, createComment);
commentRouter.put('/:id', authMiddleware, commentModifyMiddleware, updateComment);
commentRouter.delete('/:id', authMiddleware, commentModifyMiddleware, deleteComment);
commentRouter.get('/post/:id', authMiddleware, pagingMiddleware(true), getPostComments);

module.exports = commentRouter;