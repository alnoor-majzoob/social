const { CommentModel } = require('../model/comment');
const asyncHandler = require('express-async-handler');

const commentModifyMiddleware = asyncHandler(async (req, res, next) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('Id parameter is not exist.');
    }

    let comment = undefined;
    try {
        comment = await CommentModel.findById(id);
    } catch (e) {
        res.status(400);
        throw Error('Comment not found.');
    }

    if (!comment) {
        res.status(400);
        throw Error('Comment not found.');
    }

    if (comment.userId.toString() !== req.user._id.toString()) {
        res.status(400);
        throw Error('You are not allowed to modify this comment.');
    }

    req.comment = comment;
    next();
});

module.exports = commentModifyMiddleware;