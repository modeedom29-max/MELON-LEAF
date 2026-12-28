import { cp, mkdir, readFile, rm, writeFile } from "node:fs/promises";

const outputDirectory = new URL("../www/", import.meta.url);
const sourceDirectory = new URL("../", import.meta.url);

await rm(outputDirectory, { recursive: true, force: true });
await mkdir(outputDirectory, { recursive: true });

await cp(new URL("index.html", sourceDirectory), new URL("customer.html", outputDirectory));

const ownerPage = await readFile(new URL("owner.html", sourceDirectory), "utf8");
const appOwnerPage = ownerPage.replaceAll('href="./index.html"', 'href="./customer.html"');
await writeFile(new URL("index.html", outputDirectory), appOwnerPage);
await writeFile(new URL("owner.html", outputDirectory), appOwnerPage);

for (const file of [
  "styles.css",
  "manifest.webmanifest",
  "service-worker.js",
]) {
  await cp(new URL(file, sourceDirectory), new URL(file, outputDirectory));
}

await cp(new URL("icons", sourceDirectory), new URL("icons", outputDirectory), {
  recursive: true,
});
