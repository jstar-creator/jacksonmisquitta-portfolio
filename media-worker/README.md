# Portfolio media worker

This service runs outside Cloudflare Pages because Reel downloading and FFmpeg transcoding require a long-running process and temporary disk.

## Deploy

Deploy this directory as a Docker service on a host that supports Docker and persistent outbound network access. Configure the variables in `.env.example`. Keep `SUPABASE_SERVICE_ROLE_KEY` only in the worker's server-side environment. Never add it to Vite/Cloudflare variables.

Set `VITE_MEDIA_WORKER_URL` in Cloudflare Pages to the worker's HTTPS origin and redeploy the frontend.

## What it does

- Verifies the Supabase access token and checks `public.admin_users` before either endpoint runs.
- Imports public Instagram Reels/videos with the specialist `parth-dl` Python package (pinned to 1.2.1).
- Imports TikTok, Facebook, YouTube, X, Vimeo and other supported sites with yt-dlp and its Node.js/EJS extractor support.
- Exposes `POST /api/media/ingest`; the former Instagram endpoint remains as a backwards-compatible alias.
- Uses FFprobe to validate the source, then FFmpeg H.264 CRF 18 + AAC + faststart to create a web-ready MP4 while retaining source dimensions.
- Uploads the optimized MP4 and a poster frame to the existing `portfolio-media` bucket.
- Deletes temporary source and output files after processing. The source is not deleted until the optimized video has passed validation and uploaded successfully.
- Discovers existing logo assets from a public website's icon links and Open Graph/Twitter metadata. It does not scrape social platforms or generate logos.
- Restricts website discovery to public HTTP(S) hosts and checks DNS results to reduce SSRF risk.

## Limitations

Platform support depends on each extractor and can change. Instagram can still rate-limit anonymous cloud requests; `parth-dl` uses public logged-out extraction only and does not bypass login walls or access controls. Other platforms may also block cloud IPs, require authentication or enforce regional limits. Private/login-gated posts may fail. Do not upload account passwords or session cookies to this service. Import only content you own or are authorized to use. CRF 18 is a high-quality lossy encode, not mathematically lossless. The worker uses ephemeral temporary storage and removes it after each job. For larger production workloads, add job queueing, rate limits, request authentication monitoring and persistent job records.
