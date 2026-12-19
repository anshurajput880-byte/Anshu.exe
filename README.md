# ANSHU.EXE

A responsive personal digital-universe portfolio for Anshu.

## Run locally
This is a static website — no build step required.

1. Clone or download this repository.
2. Open `index.html` in a browser, or use VS Code Live Server.
3. Edit profile links and public service configuration in `config.js`.

## Features
- Responsive dark editorial/brutalist design with electric-lime accents.
- Live public GitHub repositories, starred repositories, activity and language views.
- Supabase-powered Live Status panel; manage it at `/admin.html`.
- Interactive terminal, random message generator and hidden archive.
- Soundtrack panel stays in standby and displays “Nothing playing right now” until a future integration is added.

## Supabase setup
1. Run `supabase-setup.sql` in your Supabase SQL Editor.
2. In Supabase Authentication, create your own admin user and disable public sign-ups.
3. Add the Supabase project URL and anon/publishable key to `config.js`.
4. Open `/admin.html`, sign in and publish your status.

Never put a Supabase service-role/secret key or database password in website files.

## Deploy
This is a static site. Publish the repository root using GitHub Pages, Netlify, Cloudflare Pages, or a static hosting service on Railway.

## Profile
- GitHub: https://github.com/anshurajput880-byte/
- Instagram: https://instagram.com/anshuuwastaken
- Snapchat: @anshuuwastaken
