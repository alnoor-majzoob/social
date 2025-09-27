const mongoose = require('mongoose');
const { UserModel, UserDto } = require('./user');

const postSchema = new mongoose.Schema({
    caption: {
        type: String,
        required: true,
    },
    image: {
        type: String,
        required: true,
    },
    userId: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'User',
        required: true,
    },
    likes: {
        type: [String],
        default: 0,
    },
    comments: {
        type: Number,
        default: 0,
    },
}, { timestamps: true });

postSchema.post('save', async (doc) => {
    const user = await UserModel.findById(doc.userId);
    user.postsCount = user.postsCount + 1;
    await user.save();
});

postSchema.methods.isLikedByUser = function (id) {
    return this.likes.includes(id.toString());
};

postSchema.methods.toggleLike = async function (isLiked, id) {
    if (isLiked) {
        this.likes = this.likes.filter(e => e !== id.toString());
    } else {
        this.likes = [...this.likes, id.toString()];
    }
}

postSchema.post('findOneAndDelete', async (doc) => {
    const user = await UserModel.findById(doc.userId);
    user.postsCount = user.postsCount - 1;
    await user.save();
});

const PostModel = mongoose.model('Post', postSchema);



const PostDto = (post, useUserDto, req) => {
    return {
        id: post._id,
        caption: post.caption,
        image: post.image,
        likes: post.likes.length,
        comments: post.comments,
        user: useUserDto ? UserDto(post.userId) : post.userId._id,
        created_at: post.createdAt,
        is_liked: !req ? false : post.likes.includes(req.user._id.toString()),
    };
};

module.exports = {
    PostModel,
    PostDto,
}