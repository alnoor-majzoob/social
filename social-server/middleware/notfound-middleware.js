const notFoundMiddleware = (req, res, next) => {
    res.status(404);

    next(Error('The requested uri is not found'));
}

module.exports = notFoundMiddleware;