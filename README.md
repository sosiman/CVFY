# CvFy

[![MadeWithVueJs.com shield](https://madewithvuejs.com/storage/repo-shields/3280-shield.svg)](https://madewithvuejs.com/p/cvfy/shield-link)

![CvFy](/public/CvFy.png)

CvFy is an open-sourced multilingual app that makes CV creation faster and easier.

> [!NOTE]
> PDF creation is client-side only, so results may differ among browsers.

Demo: https://cvfy.xyz/

## Docker / Dockploy

This project can run as a Nuxt 3 production server on port `3000`.

### Build

```bash
docker build -t cvfy .
```

### Run (local)

```bash
docker run --rm -p 3000:3000 cvfy
```

### Notes for Dockploy + Cloudflare Tunnel

- The container listens on `3000` (Dockploy default).
- If you already use host port `3000` for another app, publish a different host port (example: `3005:3000`) and point your Cloudflare Tunnel route to `http://<host>:3005`.
- If you prefer changing the container port instead of port-mapping, set `PORT` (and optionally `NITRO_PORT`) in the container environment and ensure Dockploy/Tunnel points to that same port.

## Features
- Multilingual
- Custom themes (layout and color)
- No login required
- Responsive design
- Accessible
- SEO
- PWA
- Offline

## Tech Stack
- HTML
- TypeScript
- PostCSS
- TailwindCSS
- Nuxt 3
- Cloudflare Pages
