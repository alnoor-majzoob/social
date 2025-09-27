const asyncHandler = require("express-async-handler");
const { PostModel } = require("../model/post");
const { CommentModel, CommentDto } = require("../model/comment");

const createComment = asyncHandler(async (req, res) => {
    const { content, post_id } = req.body;

    if (!content || !post_id) {
        res.status(400);
        throw Error('All fields are required.');
    }

    const post = await PostModel.findById(post_id);

    if (!post) {
        res.status(404);
        throw Error('Post not found');
    }

    const comment = CommentModel({
        content,
        postId: post_id,
        userId: req.user.id,
    });

    await comment.save();

    return res.status(201).json({
        success: true,
        message: 'Comment created successfully',
        data: CommentDto(await comment.populate('userId'),),
    });
});

const updateComment = asyncHandler(async (req, res) => {
    const { content } = req.body;

    if (!content) {
        res.status(400);
        throw Error('"content" field is required');
    }

    req.comment.content = content;
    await req.comment.save();
    await req.comment.populate('userId');

    return res.status(200).json({
        success: true,
        message: 'Comment updated successfully',
        data: CommentDto(req.comment, req),
    });
});

const deleteComment = asyncHandler(async (req, res) => {
    await CommentModel.findOneAndDelete({ _id: req.comment._id });

    return res.status(200).json({
        success: true,
        message: 'Comment deleted successfully',
        data: CommentDto(req.comment),
    });
});

const getPostComments = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('Post id is not provided in url path.');
    }

    const post = await PostModel.findById(id);

    if (!post) {
        res.status(404);
        throw Error('Post not found.');
    }

    const commentsCount = await CommentModel.find({
        postId: id,
    }).countDocuments();
    const comments = await CommentModel.find({
        postId: id,
    }).skip(req.start).limit(req.limit).populate('userId');

    return res.status(200).json({
        success: true,
        message: 'Post comments fetched successfully.',
        data: {
            page: req.page,
            next_page: req.calcNextPage(commentsCount),
            prev_page: req.prevPage,
            all_pages: req.calcAllPages(commentsCount),
            limit: req.limit,
            data: comments.map(e => CommentDto(e, req)),
        }
    });
});

module.exports = {
    createComment,
    updateComment,
    deleteComment,
    getPostComments,
};