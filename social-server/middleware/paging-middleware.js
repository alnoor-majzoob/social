const pagingMiddleware = (pageBase) => (req, res, next) => {

    const limit = parseInt(req.query.limit || 5);

    if (pageBase) {
        const page = parseInt(req.query.page || 0);
        const prevPage = page - 1 >= 0 ? page - 1 : null;
        const nextPage = page + 1;

        req.page = page;
        req.limit = limit;
        req.prevPage = prevPage;
        req.nextPage = nextPage;
        req.start = page * limit;
        req.end = req.start + limit;
        req.calcNextPage = (len) => calcNextPage(len, page, limit);
        req.calcAllPages = (len) => Math.ceil(len / limit);
    } else {
        const offset = parseInt(req.query.offset || 0);
        const prevOffset = offset - limit >= 0 ? offset - limit : null;
        const nextOffset = offset + limit;

        req.page = page;
        req.limit = limit;
        req.prevOffset = prevOffset;
        req.nextOffset = nextOffset;
        req.calcNextOffset = (len) => calcNextOffset(len, offset, limit);
    }

    next();
};

function calcNextPage(len, page, limit) {
    return (page * limit) + limit < len ? page + 1 : null;
}

function calcNextOffset(len, offset, limit) {
    return offset + limit < len ? offset + limit : null;
}

module.exports = pagingMiddleware;