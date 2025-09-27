const multer = require('multer');
const p = require('path');

const imageStorage = (actualPath, publicPath) => multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, actualPath);
    },
    filename: (req, file, cb) => {
        const suffix = Date.now() + '.' + Math.round(Math.random() * 1e9);
        const name = file.fieldname + '.' + suffix + '.jpeg';

        file.publicPath = p.join(publicPath ?? actualPath, name);
        cb(null, name);
    }
});

module.exports = imageStorage;