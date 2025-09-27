const asyncHandler = require('express-async-handler');
const path = require('path');
const url = require('whatwg-url');
const fs = require('fs/promises');
const { PostModel, PostDto } = require('../model/post');
const { UserModel, UserDto } = require('../model/user');
const { CommentModel } = require('../model/comment');

const createPost = asyncHandler(async (req, res) => {
    if (!req.file) {
        res.status(400);
        throw Error('Post image is required.');
    }

    const { caption } = req.body;

    if (!caption) {
        res.status(400);
        throw Error('Post caption is required.');
    }

    let newPost = new PostModel({
        caption,
        userId: req.user._id,
        image: 'http://localhost:' + process.env.PORT + req.file.publicPath,
    });

    await newPost.save();
    newPost = await newPost.populate('userId');

    return res.status(201).json({
        success: true,
        message: 'Post created successfully',
        data: PostDto(newPost, true),
    });
});

const updatePost = asyncHandler(async (req, res) => {
    const { caption } = req.body;

    if (!req.file && !caption) {
        res.status(400);
        throw Error('At least provide image or caption.');
    }

    if (req.file) {
        const filepath = url.parseURL(req.post.image).path;
        const fullpath = path.join('./', 'public', filepath.join(path.sep));

        await fs.unlink(fullpath);
        req.post.image = 'http://localhost:' + process.env.PORT + req.file.publicPath;
    }

    if (caption) {
        req.post.caption = caption;
    }

    await req.post.save();

    return res.status(201).json({
        success: true,
        message: 'Post updated successfully',
        data: PostDto(req.post, true, req = req),
    });
});

const deletePost = asyncHandler(async (req, res) => {
    const filepath = url.parseURL(req.post.image).path;
    const fullpath = path.join('./', 'public', filepath.join(path.sep));

    await fs.unlink(fullpath);
    await PostModel.findOneAndDelete({ _id: req.post._id });
    await CommentModel.deleteMany({ postId: req.post._id });

    return res.status(201).json({
        success: true,
        message: 'Post deleted successfully',
        data: PostDto(req.post),
    });
});

const getUserPosts = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('User id not provided');
    }

    const postsCount = await PostModel.find({ userId: id }).countDocuments();
    const posts = await PostModel.find({ userId: id }).populate('userId').skip(req.start).limit(req.limit);

    return res.status(200).json({
        success: true,
        message: 'User posts fetched successfully.',
        data: {
            page: req.page,
            limit: req.limit,
            next_page: req.calcNextPage(postsCount),
            prev_page: req.prevPage,
            all_pages: req.calcAllPages(postsCount),
            data: posts.map(e => PostDto(e, req = req)),
        }
    });
});

const getTimelinePosts = asyncHandler(async (req, res) => {
    const condition = {
        $or: [
            {
                userId: req.user.id,
            },
            {
                userId: {
                    $in: req.user.following,
                },
            },
        ]
    };

    const postsCount = await PostModel.find(condition).countDocuments();
    const posts = await PostModel.find(condition).skip(req.start).limit(req.limit).populate('userId').sort({ createdAt: -1 });

    return res.status(200).json({
        success: true,
        message: 'Timeline posts fetched successfully.',
        data: {
            page: req.page,
            limit: req.limit,
            next_page: req.calcNextPage(postsCount),
            prev_page: req.prevPage,
            all_pages: req.calcAllPages(postsCount),
            data: posts.map(e => PostDto(e, true, req = req)),
        }
    });
});

const togglePostLikeStatus = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('User id not provided');
    }

    const post = await PostModel.findById(id);

    if (!post) {
        res.status(404);
        throw Error('Post not found');
    }

    const isLiked = post.isLikedByUser(req.user._id);
    post.toggleLike(isLiked, req.user._id);

    await post.save();

    return res.status(200).json({
        success: true,
        message: 'Post like status is toggled successfully.',
        data: PostDto(post, req = req),
    });
});

const getUserLikePost = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('User id not provided');
    }

    const post = await PostModel.findById(id);

    if (!post) {
        res.status(404);
        throw Error('Post not found');
    }

    const usersPromises = post.likes.slice(req.start, req.end >= users.length ? users.length : req.end).map(async (e) => await UserModel.findById(e));
    const users = await Promise.all(usersPromises);

    return res.status(200).json({
        success: true,
        message: 'Post liked users fetched successfully.',
        data: {
            page: req.page,
            limit: req.limit,
            next_page: req.calcNextPage(post.likes.length),
            prev_page: req.prevPage,
            all_pages: req.calcAllPages(users.likes.length),
            data: users.map(e => UserDto(e, req)),
        }
    });
});

module.exports = {
    createPost,
    updatePost,
    deletePost,
    getUserPosts,
    getTimelinePosts,
    togglePostLikeStatus,
    getUserLikePost,
}