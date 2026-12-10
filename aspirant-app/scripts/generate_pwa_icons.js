const fs = require('fs');
const path = require('path');
const zlib = require('zlib');

/**
 * Creates a minimal valid uncompressed PNG file of width x height with RGB colors
 */
function createPNG(width, height, colorFn) {
  // Raw RGBA pixels
  // Scanline format: filter byte (0) + width * 4 bytes
  const rowSize = 1 + width * 4;
  const rawData = Buffer.alloc(height * rowSize);

  for (let y = 0; y < height; y++) {
    const rowOffset = y * rowSize;
    rawData[rowOffset] = 0; // Filter type 0 (None)

    for (let x = 0; x < width; x++) {
      const pixelOffset = rowOffset + 1 + x * 4;
      const [r, g, b, a] = colorFn(x, y, width, height);
      rawData[pixelOffset] = r;
      rawData[pixelOffset + 1] = g;
      rawData[pixelOffset + 2] = b;
      rawData[pixelOffset + 3] = a;
    }
  }

  // Compress IDAT chunk
  const compressed = zlib.deflateSync(rawData);

  // Helper to build chunk
  function chunk(type, data) {
    const len = Buffer.alloc(4);
    len.writeUInt32BE(data.length, 0);

    const typeBuf = Buffer.from(type, 'ascii');
    const crcData = Buffer.concat([typeBuf, data]);

    let crc = 0xffffffff;
    for (let i = 0; i < crcData.length; i++) {
      crc ^= crcData[i];
      for (let j = 0; j < 8; j++) {
        crc = (crc >>> 1) ^ (crc & 1 ? 0xedb88320 : 0);
      }
    }
    crc ^= 0xffffffff;

    const crcBuf = Buffer.alloc(4);
    crcBuf.writeInt32BE(crc, 0);

    return Buffer.concat([len, typeBuf, data, crcBuf]);
  }

  // PNG Signature
  const signature = Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]);

  // IHDR chunk: 13 bytes
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(width, 0);
  ihdr.writeUInt32BE(height, 4);
  ihdr[8] = 8; // bit depth
  ihdr[9] = 6; // color type: 6 = RGBA
  ihdr[10] = 0; // compression
  ihdr[11] = 0; // filter
  ihdr[12] = 0; // interlace

  const ihdrChunk = chunk('IHDR', ihdr);
  const idatChunk = chunk('IDAT', compressed);
  const iendChunk = chunk('IEND', Buffer.alloc(0));

  return Buffer.concat([signature, ihdrChunk, idatChunk, iendChunk]);
}

const iconsDir = path.resolve(__dirname, '..', 'public', 'icons');
if (!fs.existsSync(iconsDir)) {
  fs.mkdirSync(iconsDir, { recursive: true });
}

// Color generator: Deep emerald background (#0b2a20) with gold border & center shield (#f59e0b)
function iconColor(x, y, w, h) {
  const cx = w / 2;
  const cy = h / 2;
  const dx = (x - cx) / (w / 2);
  const dy = (y - cy) / (h / 2);
  const dist = Math.sqrt(dx * dx + dy * dy);

  // Outer border circle / shield
  if (dist > 0.95) {
    return [0, 0, 0, 0]; // Transparent edge
  }
  if (dist > 0.88) {
    return [245, 158, 11, 255]; // Gold ring
  }
  if (dist > 0.84) {
    return [11, 42, 32, 255]; // Gap
  }

  // Center emblem area
  const centerDist = Math.sqrt(dx * dx * 1.5 + dy * dy);
  if (centerDist < 0.45) {
    // Golden center shield
    return [245, 158, 11, 255];
  }

  // Deep Emerald body (#0b2a20)
  return [11, 42, 32, 255];
}

const icon192 = createPNG(192, 192, iconColor);
const icon512 = createPNG(512, 512, iconColor);

fs.writeFileSync(path.join(iconsDir, 'icon-192.png'), icon192);
fs.writeFileSync(path.join(iconsDir, 'icon-512.png'), icon512);

console.log('✅ Generated public/icons/icon-192.png and icon-512.png');
