import { readFile } from "node:fs/promises";

import wtf from "wtf_wikipedia";

import txt2md from "wtf-plugin-markdown";

wtf.extend(txt2md);

/** @type {function(string): string} */
export const wtxt2md = (wtxt) => wtf(wtxt).markdown();

/** @type {function(): Promise<string>} */
export const stdin2str = async () => {
  return readFile(
    "/dev/stdin",
    Object.freeze({ encoding: "utf8" }),
  );
};

/** @type {function(): Promise<()>} */
export const stdin2wtxt2md = async () => {
  return stdin2str()
    .then(wtxt2md)
    .then(console.info);
};

/** @type {string} */
const _myUrl = import.meta.url ?? "";

/** @type {boolean} */
const _isMain = _myUrl.endsWith(process.argv[1]);

if (_isMain) stdin2wtxt2md().catch(console.error);
