// Keeps a copy of the app on the device so it opens without a connection.
// Network first, so updates show as soon as you're online; the copy is the fallback.
const CACHE = 'carc-scorer-v4';
const FILES = ['./', 'index.html', 'board.jpg', 'assets/icon.svg', 'manifest.webmanifest',
  'assets/icon-192.png', 'assets/icon-512.png', 'assets/icon-maskable-512.png', 'assets/apple-touch-icon.png', 'assets/almendra-bold.woff2'];

self.addEventListener('install', event => {
  event.waitUntil(caches.open(CACHE)
    .then(cache => cache.addAll(FILES.map(f => new Request(f, { cache: 'reload' }))))
    .then(() => self.skipWaiting()));
});

self.addEventListener('activate', event => {
  // Only clear this app's old caches: other sites can share the same origin on GitHub Pages.
  event.waitUntil(caches.keys()
    .then(keys => Promise.all(keys.filter(k => k.startsWith('carc-scorer-') && k !== CACHE).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});

self.addEventListener('fetch', event => {
  const req = event.request;
  if (req.method !== 'GET' || !req.url.startsWith(self.registration.scope)) return;
  const fromCache = () => caches.open(CACHE).then(c => c.match(req, { ignoreSearch: true }));
  const fromNetwork = fetch(req, { cache: 'no-cache' }).then(res => {
    if (res.ok) {
      const copy = res.clone();
      event.waitUntil(caches.open(CACHE).then(c => c.put(req, copy)));
    }
    return res;
  });
  // A weak signal shouldn't leave the app hanging: after 4 seconds use the saved copy if there is one.
  const slow = new Promise(resolve => setTimeout(resolve, 4000)).then(fromCache).then(hit => hit || fromNetwork);
  event.respondWith(Promise.race([fromNetwork, slow]).catch(() => fromCache().then(hit => hit || Response.error())));
});
