const jwt = require('jsonwebtoken');

function generateAccessToken(user) {
    return jwt.sign({
        id: user._id,
    }, process.env.JWT_SECRET, {
        expiresIn: '3 days',
    },);
}

module.exports = generateAccessToken;