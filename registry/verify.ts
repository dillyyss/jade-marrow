import {readFileSync} from "node:fs";
import {resolve} from "node:path";
import {pathToFileURL} from "node:url";
const v = await import(pathToFileURL(resolve(process.argv[2], "scripts/validate.ts")).href);
const dir = "registry-prep-0.0.32";
const entry = JSON.parse(readFileSync(dir + "/jade-marrow.registry-draft.json", "utf8"));
const errors = [], warnings = [];
v.validateMod(entry, entry.id, errors, undefined, warnings);
const ver = entry.versions.at(-1);
for (const layer of ver.layers) {
  const bytes = readFileSync(dir + "/layers/" + layer.urls[0].split("/").pop());
  if (bytes.length !== layer.size || v.blake3Hex(bytes) !== layer.blake3) errors.push(layer.kind + " digest mismatch");
  errors.push(...v.scanZipSafety(bytes, layer.kind === "code", v.maxZipEntriesForLayer(layer.kind)));
  if (layer.kind === "code") errors.push(...v.verifyCodeArchive(bytes, {id:entry.id,version:ver.version,mc:ver.mc,side:entry.side,caps:ver.caps,deps:[],needsPcAccess:false}));
}
console.log(JSON.stringify({errors,warnings, layers:ver.layers.length}));
if (errors.length) process.exit(1);
