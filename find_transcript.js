const fs = require('fs');
const content = fs.readFileSync('original_notetest.lua', 'utf8');

const lines = content.split('\n');
console.log("=== Matching lines in original_notetest.lua ===");
lines.forEach((line, index) => {
    if (line.includes("Btn") || line.includes("Mobile") || line.includes("Touch") || line.includes("InputBegan") || line.includes("SafeArea")) {
        console.log(`${index + 1}: ${line}`);
    }
});
console.log("=== End ===");
