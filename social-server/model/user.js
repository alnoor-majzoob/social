const mongoose = require('mongoose');

const userSchema = new mongoose.Schema({
    firstName: {
        type: String,
        required: true,
    },
    lastName: {
        type: String,
        required: true,
    },
    email: {
        type: String,
        required: true,
        uniqe: true,
    },
    password: {
        type: String,
        required: true,
    },
    birthday: {
        type: Number,
        required: true,
    },
    bio: String,
    profileImage: String,
    postsCount: {
        type: Number,
        default: 0,
    },
    following: {
        type: [String],
        default: [],
    },
    followers: {
        type: [String],
        default: [],
    }
});

userSchema.methods.isFollowedByUser = function (user) {
    return this.followers.includes(user._id.toString());
}

userSchema.methods.isFollowingUser = function (user) {
    return this.following.includes(user._id.toString());
}

userSchema.methods.toggleFollowStatusForTargetUser = function (user) {
    const isFollowed = this.isFollowedByUser(user);

    if (isFollowed) {
        this.followers = this.followers.filter(e => e !== user._id.toString());
    } else {
        this.followers = [...this.followers, user._id.toString()];
    }
}

userSchema.methods.toggleFollowStatusForRequestUser = function (user) {
    const isFollowing = this.isFollowingUser(user);

    if (isFollowing) {
        this.following = this.following.filter(e => e !== user._id.toString());
    } else {
        this.following = [...this.following, user._id.toString()];
    }
}

const UserModel = mongoose.model('User', userSchema);

const UserDto = (user, req) => {
    console.log(user);
    return {
        id: user._id,
        first_name: user.firstName,
        last_name: user.lastName,
        profile_image: user.profileImage ?? null,
        bio: user.bio ?? null,
        posts_count: user.postsCount,
        birthday: user.birthday,
        followers: user.followers.length,
        following: user.following.length,
        is_followed: !req ? false : req.user._id.toString() === user._id.toString() ? true : user.followers.includes(req.user._id.toString()),
    };
};

module.exports = {
    UserModel,
    UserDto,
}