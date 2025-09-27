const { Router } = require('express');
const { createPost, updatePost, deletePost, getUserPosts, getTimelinePosts, togglePostLikeStatus, getUserLikePost } = require('../controller/post-controller');
const authMiddleware = require('../middleware/auth-middleware');
const imageUploadMiddleware = require('../middleware/image-upload-middleware');
const imageResizeMiddleware = require('../middleware/image-resize-middleware');
const postModifyMiddleware = require('../middleware/post-modify-middleware');
const pagingMiddleware = require('../middleware/paging-middleware');
const postRouter = Router();

postRouter.post('/', authMiddleware, imageUploadMiddleware('../social-app/public/images/posts', '/images/posts').single('post_image'), imageResizeMiddleware(), createPost);
postRouter.put('/:id', authMiddleware, postModifyMiddleware, imageUploadMiddleware('../social-app/public/images/posts', '/images/posts').single('post_image'), imageResizeMiddleware(), updatePost);
postRouter.delete('/:id', authMiddleware, postModifyMiddleware, deletePost);
postRouter.get('/user/:id', authMiddleware, pagingMiddleware(true), getUserPosts);
postRouter.get('/timeline', authMiddleware, pagingMiddleware(true), getTimelinePosts);
postRouter.put('/:id/toggle-like', authMiddleware, togglePostLikeStatus);
postRouter.get('/:id/likes', authMiddleware, pagingMiddleware(true), getUserLikePost);

module.exports = postRouter;