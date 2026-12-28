import { cp, mkdir, rm } from "node:fs/promises";

const outputDirectory = new URL("../www/", import.meta.url);
const sourceDirectory = new URL("../", import.meta.url);

await rm(outputDirectory, { recursive: true, force: true });
await mkdir(outputDirectory, { recursive: true });

for (const file of [
  "index.html",
  "owner.html",
  "styles.css",
  "manifest.webmanifest",
  "service-worker.js",
]) {
  await cp(new URL(file, sourceDirectory), new URL(file, outputDirectory));
}

await cp(new URL("icons", sourceDirectory), new URL("icons", outputDirectory), {
  recursive: true,
});
