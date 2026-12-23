# Premium Wedding Invitation Demo V2

A mobile-first personalised wedding invitation built with Next.js.

## Included
- Personalised guest links (`/invitation/demo`, `/invitation/pamod-demo`, `/invitation/family-demo`)
- Premium opening invitation screen
- Cinematic responsive hero
- Countdown timer
- Event / venue sections
- Google Maps directions
- Add to Google Calendar
- Gallery placeholders + lightbox
- RSVP form and guest count
- Private message field
- Demo wishes wall
- Admin dashboard at `/admin`
- Supabase-ready RSVP persistence

## Run locally
Requires Node.js 20.9+.

```bash
npm install
npm run dev
```
Then open `http://localhost:3000/invitation/demo`.

## Supabase
1. Create a Supabase project.
2. Run `supabase.sql` in the SQL editor.
3. Copy `.env.example` to `.env.local` and add your project URL/key.
4. Restart the dev server.

Important: `supabase.sql` is a demo-friendly starter. Before using real guest data, add authentication to `/admin` and tighten Row Level Security policies.

## Photos and music
The gallery intentionally uses visual placeholders so the project works without copyrighted/demo assets. Replace the placeholder backgrounds with the couple's own photos. The music button is UI-ready; add a licensed/owned audio file and an `<audio>` element before production.

## Deploy
Push the project to GitHub and import it into Vercel, then add the same environment variables in Vercel. A custom domain can be attached after deployment.


## Final demo polish

This build includes the premium entrance, personalised guest links, live countdown, event cards, Google Maps, Add to Calendar, real web-hosted demo wedding photography, lightbox gallery, RSVP flow, wishes, and admin dashboard.

### Optional background music
Place a licensed wedding track at `public/music.mp3`. The Open Invitation and Music controls are already wired to it. Browsers require a user gesture before audio can begin. A suitable source is Pixabay Music; verify the current licence for the exact track you choose.

### Demo photography
The demo uses remote Pexels image URLs. For a real wedding, download and optimise the couple's own images into `public/photos/` and replace the URLs in `app/invitation/[token]/page.tsx`.
