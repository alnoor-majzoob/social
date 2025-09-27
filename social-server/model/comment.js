const mongoose = require('mongoose');
const { UserDto } = require('./user');
const { PostModel } = require('./post');


const commentSchema = new mongoose.Schema({
    content: {
        type: String,
        required: true,
    },
    userId: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'User',
        required: true,
    },
    postId: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'Post',
        required: true,
    },
}, { timestamps: true });

commentSchema.post('save', async (doc) => {
    const post = await PostModel.findById(doc.postId);
    post.comments = post.comments + 1;
    await post.save();
});

commentSchema.post('findOneAndDelete', async (doc) => {
    const post = await PostModel.findById(doc.postId);
    post.comments = post.comments - 1;
    await post.save();
});

const CommentModel = mongoose.model('Comment', commentSchema);

const CommentDto = (comment, req) => {
    return {
        id: comment._id,
        content: comment.content,
        user: UserDto(comment.userId, req),
        post_id: comment.postId,
        updated_at: comment.updatedAt,
    };
};

module.exports = {
    CommentModel,
    CommentDto,
    commentSchema,
}