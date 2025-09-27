const sharp = require('sharp');
const asyncHandler = require('express-async-handler');
const fs = require('fs/promises');

const imageResize = (width, height, quality) => asyncHandler(async (req, res, next) => {
    if (!req.files && !req.file) {
        return next();
    }

    if (req.files) {

        for (let file in req.files) {
            await resizeImageFile(width, height, quality, file);
        }
    }

    if (req.file) {
        await resizeImageFile(width, height, quality, req.file);
    }
    next();
});

const resizeImageFile = async (width, height, quality, file) => {
    const buffer = await fs.readFile(file.path);
    await fs.unlink(file.path);

    return await sharp(input = buffer).resize(width || null, height || null)
        .toFormat('jpeg')
        .jpeg({ quality: quality || null })
        .toFile(file.path);
}

module.exports = imageResize;