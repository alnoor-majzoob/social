const multer = require('multer');
const path = require('path');
const imageFilter = require('../util/image_filter');
const imageStorage = require('../util/image-disk-storage');

module.exports = (actualPath, publicPath) => multer({
    storage: imageStorage(actualPath, publicPath),
    limits: {
        fileSize: 5 * 1024 * 1024,
    },
    fileFilter: imageFilter,

});