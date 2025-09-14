#!/bin/node

import fs from "fs";
import path from "path";
import process from "process";

const file = process.argv[2];

if (!file) {
  console.error("Error: file not specified");
  process.exit(1);
}

const filePath = path.resolve(process.cwd(), file);
const bytes = fs.readFileSync(filePath);
const slice = bytes.subarray(0xa0, 0xbd);
const checksum = (slice.reduce((prev, acc) => (prev -= acc), 0) - 0x19) & 0xff;
const checksumHex = checksum.toString(16).toUpperCase().padStart(2, "0");

console.log(`checksum: 0x${checksumHex}`);
