const imageFilter = (req, file, cb) => {
    if (file.mimetype.startsWith('image')) {
        cb(null, true);
    } else {
        cb('unspported file format', false);
    }
}

module.exports = imageFilter;