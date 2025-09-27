const asyncHandler = require("express-async-handler");
const path = require('path');
const url = require('whatwg-url');
const fs = require('fs/promises');
const { UserModel, UserDto } = require("../model/user");

const toggleFollowStatus = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('Pleace provide profile id in request params.');
    }

    const user = await UserModel.findById(id);

    if (!user) {
        res.status(404);
        throw Error('Pofile not found.');
    }

    user.toggleFollowStatusForTargetUser(req.user);
    req.user.toggleFollowStatusForRequestUser(user);

    await req.user.save();
    await user.save();

    return res.status(200).json({
        success: true,
        message: 'Follow status toggled successfully.',
        data: UserDto(req.user, req),
    });
});

const getProfile = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('Pleace provide profile id in request params.');
    }

    const user = await UserModel.findById(id);

    if (!user) {
        res.status(404);
        throw Error('Pofile not found.');
    }

    return res.status(200).json({
        success: true,
        message: 'Pofile fetched successfully.',
        data: UserDto(user, req),
    });
});

const searchProfile = asyncHandler(async (req, res) => {
    const q = req.query.q;

    if (!q || q.trim().length == 0) {
        return res.status(200).json({
            success: true,
            message: 'Profile search successfull.',
            prev_page: null,
            next_page: null,
            all_pages: 0,
            data: [],
        });
    }

    const profiles = (await UserModel.find()).filter((doc) => doc._id.toString() !== req.user._id.toString() && (doc.firstName.toLowerCase().includes(q.toLowerCase()) || doc.lastName.toLowerCase().includes(q.toLowerCase())),);

    return res.status(200).json({
        success: true,
        message: 'Profile search successfull.',
        data: {
            page: req.page,
            limit: req.limit,
            next_page: req.calcNextPage(profiles.length),
            prev_page: req.prevPage,
            all_pages: req.calcAllPages(profiles.length),
            data: profiles.slice(req.start, req.end >= profiles.length ? profiles.length : req.end).map(e => UserDto(e, req)),
        }
    });
});

const updateProfile = asyncHandler(async (req, res) => {
    const { bio } = req.body;

    if (!req.file && !bio) {
        res.status(400);
        throw Error('At least provide image or bio.');
    }

    if (req.file) {
        if (req.user.profileImage) {
            const filepath = url.parseURL(req.user.profileImage).path;
            const fullpath = path.join('./', 'public', filepath.join(path.sep));

            await fs.unlink(fullpath);
        }

        req.user.profileImage = 'http://localhost:' + process.env.PORT + req.file.publicPath;
    }

    if (bio) {
        req.user.bio = bio;
    }

    await req.user.save();

    return res.status(201).json({
        success: true,
        message: 'Profile updated successfully',
        data: UserDto(req.user),
    });
});

const getFollowers = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('Pleace provide profile id in request params.');
    }

    const user = await UserModel.findById(id);

    if (!user) {
        res.status(404);
        throw Error('Pofile not found.');
    }


    const allFollowers = await UserModel.find({
        _id: {
            $in: user.followers,
        }
    }).countDocuments();
    const followers = await UserModel.find({
        _id: {
            $in: user.followers,
        }
    }).skip(req.start, req.limit);

    return res.status(200).json({
        success: true,
        message: 'Following users fetched successfully.',
        data: {
            page: req.page,
            limit: req.limit,
            next_page: req.calcNextPage(allFollowers),
            prev_page: req.prevPage,
            all_pages: req.calcAllPages(allFollowers),
            data: followers.map(e => UserDto(e, req)),
        }
    });
});

const getFollowing = asyncHandler(async (req, res) => {
    const id = req.params.id;

    if (!id) {
        res.status(400);
        throw Error('Pleace provide profile id in request params.');
    }

    const user = await UserModel.findById(id);

    if (!user) {
        res.status(404);
        throw Error('Pofile not found.');
    }


    const allFollowing = await UserModel.find({
        _id: {
            $in: user.following,
        }
    }).countDocuments();
    const following = await UserModel.find({
        _id: {
            $in: user.following,
        }
    }).skip(req.start, req.limit);

    return res.status(200).json({
        success: true,
        message: 'Following users fetched successfully.',
        data: {
            page: req.page,
            limit: req.limit,
            next_page: req.calcNextPage(allFollowing),
            prev_page: req.prevPage,
            all_pages: req.calcAllPages(allFollowing),
            data: following.map(e => UserDto(e, req)),
        }
    });
});


module.exports = {
    toggleFollowStatus,
    getProfile,
    updateProfile,
    searchProfile,
    getFollowers,
    getFollowing,
}