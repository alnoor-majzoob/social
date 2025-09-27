const { Router } = require('express');
const authMiddleware = require('../middleware/auth-middleware');
const { toggleFollowStatus, getProfile, searchProfile, updateProfile, getFollowing, getFollowers } = require('../controller/profile-controller');
const pagingMiddleware = require('../middleware/paging-middleware');
const imageUploadMiddleware = require('../middleware/image-upload-middleware');
const userRouter = Router();

userRouter.get('/search', authMiddleware, pagingMiddleware(true), searchProfile);
userRouter.get('/:id/following', authMiddleware, pagingMiddleware(true), getFollowing);
userRouter.get('/:id/followers', authMiddleware, pagingMiddleware(true), getFollowers);
userRouter.put('/:id/toggle-follow', authMiddleware, toggleFollowStatus);
userRouter.get('/:id', authMiddleware, getProfile);
userRouter.put('/', authMiddleware, imageUploadMiddleware('../social-app/public/images/profiles', '/images/profiles').single('profile_image'), updateProfile);

module.exports = userRouter;