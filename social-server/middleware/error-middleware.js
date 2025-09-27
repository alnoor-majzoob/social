const fs = require('fs');

const errorMiddleware = (isDevMode) => (err, req, res, next) => {
    if (res.statusCode == 200) {
        res.status(500);
    }

    if (req.file) {
        fs.unlinkSync(req.file.path, (err) => { });
    }

    if (req.files) {
        for (var file in req.files) {
            fs.unlinkSync(file.path, (err) => { });
        }
    }

    const errorResponse = errorRes(res, err.message, isDevMode ? err.stack : undefined);

    return errorResponse;
};


function errorRes(res, message, stack) {
    const json = {
        success: false,
        message: message,
    };

    if (stack) {
        json.stack = stack;
    }

    return res.json(json);
}

module.exports = errorMiddleware;