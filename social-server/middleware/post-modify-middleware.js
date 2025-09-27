const { PostModel } = require('../model/post');
const asyncHandler = require('express-async-handler');

const postModifyMiddleware = asyncHandler(async (req, res, next) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('Id parameter is not exist.');
    }

    let post = undefined;
    try {
        post = await PostModel.findById(id);
    } catch (e) {
        res.status(400);
        throw Error('Post not found.');
    }

    if (!post) {
        res.status(400);
        throw Error('Post not found.');
    }

    if (post.userId.toString() !== req.user._id.toString()) {
        res.status(400);
        throw Error('You are not allowed to modify this post.');
    }

    req.post = post;
    next();
});

module.exports = postModifyMiddleware;