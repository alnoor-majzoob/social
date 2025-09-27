const express = require('express');
const mongoose = require('mongoose');
const errorMiddleware = require('./middleware/error-middleware');
const notfoundMiddleware = require('./middleware/notfound-middleware');
const authRouter = require('./route/auth-route');
const postRouter = require('./route/post-route');
const commentRouter = require('./route/comment-route');
const profileRouter = require('./route/profile-route');
require('./util/env_extractor')();

const app = express();

app.use('/images/posts', express.static('./public/images/posts'));
app.use('/images/profiles', express.static('./public/images/profiles'));
app.use(express.json());
app.use('/api/auth', authRouter);
app.use('/api/post', postRouter);
app.use('/api/comment', commentRouter);
app.use('/api/profile', profileRouter);
app.use(notfoundMiddleware);
app.use(errorMiddleware(isDevMode = true));

mongoose.connect(process.env.MONGO_URL)
    .then(() => {
        const port = process.env.PORT || 8000;
        app.listen(port, () => console.log('Server run on port: ', port));
    })
    .catch((err) => {
        console.log('Error while connecting to db.');
        console.log(err);

    });