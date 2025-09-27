const asyncHandler = require('express-async-handler');
const { UserModel, UserDto } = require('../model/user');
const generateAccessToken = require('../util/token-generator');
const bcrypt = require('bcrypt');


const loginUser = asyncHandler(async (req, res) => {
    const { email, password } = req.body;

    if (!email || !password) {
        res.status(400);
        throw Error('All fields are required.');
    }

    const user = await UserModel.findOne({ email: email.toLowerCase() });

    if (!user) {
        res.status(404);
        throw Error('User not found');
    }

    const isPasswordMatch = await bcrypt.compare(password, user.password);

    if (!isPasswordMatch) {
        res.status(400);
        throw Error('User password is incorrect.');
    }

    const accessToken = generateAccessToken(user);

    return res.status(200).json({
        success: true,
        message: 'User login successfully.',
        data: {
            user: UserDto(user),
            access_token: accessToken,
        }
    });
});

const signupUser = asyncHandler(async (req, res) => {
    const { first_name, last_name, email, password, birthday } = req.body;

    if (!first_name || !last_name || !email || !password || !birthday) {
        res.status(400);
        throw Error('All fields are required.');
    }

    const existingUser = await UserModel.find({ email });

    if (existingUser.length) {
        res.status(400);
        throw Error('Email is already taken by other user.');
    }

    const salt = await bcrypt.genSalt();
    const hashedPassword = await bcrypt.hash(password, salt);

    const newUser = new UserModel({
        firstName: first_name,
        lastName: last_name,
        email: email.toLowerCase(),
        password: hashedPassword,
        birthday,
    });
    await newUser.save();

    const accessToken = generateAccessToken(newUser);

    return res.status(201).json({
        success: true,
        message: 'User sign up successfully.',
        data: {
            user: UserDto(newUser),
            access_token: accessToken,
        }
    });
});

const refreshAccessToken = (req, res) => {
    const accessToken = generateAccessToken(req.user);

    return res.status(200).json({
        success: true,
        message: 'Access token refreshed.',
        data: {
            user: UserDto(req.user),
            access_token: accessToken,
        }
    });
};

module.exports = {
    loginUser,
    signupUser,
    refreshAccessToken,
}