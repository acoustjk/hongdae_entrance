const fs = require('fs');
const content = fs.readFileSync('hd0216.rbxlx', 'utf8');

const lines = content.split('\n');
let stack = []; // stack of { class, name }

console.log("=== Accurate UI Paths ===");

for (let i = 0; i < lines.length; i++) {
    const line = lines[i].trim();
    
    // Check for <Item class="..." referent="...">
    const itemMatch = line.match(/<Item class="([^"]+)"/);
    if (itemMatch) {
        const cls = itemMatch[1];
        let name = cls;
        // Search up to 100 lines ahead to find Name property
        for (let j = 1; j <= 100; j++) {
            if (i + j >= lines.length) break;
            const nextLine = lines[i+j].trim();
            // If we hit another Item tag, stop lookahead
            if (nextLine.startsWith("<Item")) break;
            
            const nameMatch = nextLine.match(/<string name="Name">([^<]+)<\/string>/);
            if (nameMatch) {
                name = nameMatch[1];
                break;
            }
        }
        stack.push({ class: cls, name: name });
        
        // Print path if it's UI
        if (["ScreenGui", "Frame", "TextLabel", "TextButton"].includes(cls)) {
            const path = stack.map(s => s.name).join('/');
            console.log(`${cls} Path: ${path}`);
        }
        continue;
    }
    
    // Check for </Item>
    if (line === "</Item>") {
        stack.pop();
    }
}

console.log("=== End ===");
