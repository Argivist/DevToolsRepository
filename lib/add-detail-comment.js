// add-detail-comment.js
// Usage: node tools/add-detail-comment.js <file> <detail>
// Adds a detail comment to the top of supported code/config files (skips JSON)

const fs = require('fs');
const path = require('path');

const COMMENT_BLOCKS = {
  '.ts': '// ',
  '.tsx': '// ',
  '.js': '// ',
  '.jsx': '// ',
  '.md': '<!-- ',
  '.sh': '# ',
  '.ps1': '# ',
  '.yml': '# ',
  '.yaml': '# ',
  '.env': '# ',
  '.conf': '# ',
  '.bat': 'REM ',
  '.py': '# ',
  '.rb': '# ',
  '.toml': '# ',
  '.ini': '; ',
};

function addDetailComment(filePath, detail) {
  const ext = path.extname(filePath);
  if (ext === '.json') return; // skip JSON
  const prefix = COMMENT_BLOCKS[ext];
  if (!prefix) return; // skip unknown types

  let comment;
  if (ext === '.md') {
    comment = `<!-- ${detail} -->\n`;
  } else if (ext === '.ini') {
    comment = `; ${detail}\n`;
  } else if (ext === '.bat') {
    comment = `REM ${detail}\n`;
  } else {
    comment = `${prefix}${detail}\n`;
  }

  const content = fs.readFileSync(filePath, 'utf8');
  if (content.startsWith(comment)) return; // already added
  fs.writeFileSync(filePath, comment + content, 'utf8');
}

if (require.main === module) {
  const [,, file, ...detailArr] = process.argv;
  if (!file || detailArr.length === 0) {
    console.error('Usage: node tools/add-detail-comment.js <file> <detail>');
    process.exit(1);
  }
  const detail = detailArr.join(' ');
  addDetailComment(file, detail);
}

module.exports = addDetailComment;
