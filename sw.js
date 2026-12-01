/* Animation Studio service worker.
 * - Precaches the app so it opens offline.
 * - The app's own files load from the network first (so edits show up), falling back to the cache.
 * - Google Fonts and jsDelivr libraries (the Gradio client) are cache-first.
 * - Everything else (OpenAI, Anthropic, Hugging Face, the Settings Hub) is never touched: always network.
 * The build stamps CACHE with the commit (animstudio-<commit>), so every publish refreshes installed copies.
 * If you copy sw.js somewhere without the build, bump CACHE by hand.
 */
const CACHE = 'animstudio-v1';
const SHELL = [
  './', './index.html', './manifest.webmanifest', './settings-hub-loader.js', './help.html',
  './icons/icon-192.png', './icons/icon-512.png', './icons/maskable-192.png', './icons/maskable-512.png',
  './icons/apple-touch-icon.png', './icons/favicon-32.png',
  './examples/builtin/bruno-apose.png', './examples/builtin/cabin.jpg', './examples/builtin/forest.jpg',
];
const CDN = [/^https:\/\/fonts\.googleapis\.com\//, /^https:\/\/fonts\.gstatic\.com\//, /^https:\/\/cdn\.jsdelivr\.net\/npm\//];

self.addEventListener('install', (e) => {
  e.waitUntil(caches.open(CACHE).then((c) => Promise.all(SHELL.map((u) => c.add(u).catch(() => {})))).then(() => self.skipWaiting()));
});

self.addEventListener('activate', (e) => {
  e.waitUntil(caches.keys().then((keys) => Promise.all(keys.filter((k) => k !== CACHE).map((k) => caches.delete(k)))).then(() => self.clients.claim()));
});

self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  if (url.origin === self.location.origin) { e.respondWith(networkFirst(req)); return; }
  if (CDN.some((re) => re.test(req.url))) { e.respondWith(cacheFirst(req)); return; }
  // any other host (AI APIs, the Settings Hub): leave to the network
});

async function networkFirst(req) {
  const cache = await caches.open(CACHE);
  try {
    const res = await fetch(req);
    if (res.ok) cache.put(req, res.clone());
    return res;
  } catch {
    return (await cache.match(req, { ignoreSearch: true })) || (req.mode === 'navigate' && (await cache.match('./index.html'))) || Response.error();
  }
}

async function cacheFirst(req) {
  const cache = await caches.open(CACHE);
  const hit = await cache.match(req);
  if (hit) return hit;
  const res = await fetch(req);
  if (res.ok || res.type === 'opaque') cache.put(req, res.clone());
  return res;
}
