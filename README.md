# Money Cost Information

One app for phone and PC. Each person has their own account. Record what you earn, what you spend and on what, see each day's totals, see monthly totals and download the month as a PDF.

## Try it on your computer
Open `index.html` through any local server (for example VS Code "Live Server"). With `config.js` left empty, accounts and records are saved in that browser only.

## Use the same account on phone and PC (Supabase)
1. Create a Supabase project. In **SQL Editor**, run `supabase.sql`.
2. In **Authentication > Providers**, keep Email on. For quick testing, turn off "Confirm email".
3. In **Project Settings > API**, copy the Project URL and the `anon` public key into `config.js`.
4. In **Authentication > URL Configuration**, add your Cloudflare address as the Site URL.

## Put it online (Cloudflare Pages)
- Dashboard: Workers & Pages > Create > Pages > Upload assets, then drop this whole folder.
- Or from VS Code terminal: `npx wrangler pages deploy . --project-name money-cost`

## Install as an app
- Phone (Chrome): menu > Install app / Add to Home screen. iPhone (Safari): Share > Add to Home Screen.
- PC (Chrome or Edge): the install icon in the address bar. It then opens in its own window like desktop software.

## Files
`index.html` the app, `config.js` Supabase keys, `supabase.sql` database, `manifest.webmanifest` + `sw.js` + icons make it installable.
