const { Router } = require('express');
const { loginUser, signupUser, refreshAccessToken } = require('../controller/auth-controller');
const authMiddleware = require('../middleware/auth-middleware');
const authRouter = Router();

authRouter.post('/login', loginUser);
authRouter.post('/signup', signupUser);
authRouter.get('/refresh-token', authMiddleware, refreshAccessToken);

module.exports = authRouter;