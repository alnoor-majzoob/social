const jwt = require('jsonwebtoken');
const { UserModel } = require('../model/user');
const asyncHandler = require('express-async-handler');

const authMiddleware = asyncHandler(async (req, res, next) => {
    const authHeaderValue = req.headers.Authorization || req.headers.authorization || '';
    const valueItems = authHeaderValue.split(' ');

    if (valueItems.length != 2) {
        res.status(400);
        throw Error('Authorization error: Invalid token.');
    }

    const token = valueItems[1];

    try {
        const payload = jwt.verify(token, process.env.JWT_SECRET,);
        if (!payload) {
            res.status(401);
            throw Error('Invalid Credetinitial.');
        }

        const id = payload.id;
        const user = await UserModel.findById(id);

        if (!user) {
            res.status(400);
            throw Error('User not found.');
        }

        req.user = user;
        next();
    } catch (error) {
        res.status(401);
        throw Error('Invalid credinitial.');
    }
});

module.exports = authMiddleware;
