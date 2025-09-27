const path = require('path');
const fs = require('fs');
const { env } = require('node:process');

function config(defaultPath) {

    const envFilePath = path.join(defaultPath || './', '.env');

    try {
        const data = fs.readFileSync(envFilePath).toString();

        const lines = data.split('\n').filter(e => e.trim().length !== 0);

        lines.forEach(line => {
            try {
                const lineData = line.split('=');
                if (lineData.length >= 1) {
                    const key = lineData[0].trim();
                    const value = (lineData[1] || '').trim();

                    env[key] = value;
                }

            } catch (error) {
                console.log('Error while extract data from line: ', line, '\nError:\n', error);
            }
        });

    } catch (error) {
        console.log('The is no env file on the path: ', envFilePath);
    }
}

module.exports = config;