// The web container scales to zero when idle and Twenty boots slower than
// Vercel's startup timeout, so the always-on worker pings it to stay warm.
const INTERVAL_MS = 20_000;
const url = `${process.env.SERVER_URL}/healthz`;

setInterval(() => {
  fetch(url).catch(() => {});
}, INTERVAL_MS);
