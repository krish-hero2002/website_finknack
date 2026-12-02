# FIN-KNACK ADVISORS LLP – website (Flutter)

The firm's website, built with Flutter for the web. Every push to `main` builds the site on GitHub and publishes it to GitHub Pages automatically.

## Pages
| URL | Page |
|---|---|
| `/` | Home: 3D globe hero, 18 practice areas, compliance deadlines, blogs, CraftWizHub, contact form |
| `/services`, `/services/<area>` | Searchable catalogue of all 604 services |
| `/team` | Our Team & Network of Firms |
| `/blogs`, `/blogs/<post>` | News, articles and podcast notes |
| `/contact` | Contact form (also on the home page) |

## One-time setup on GitHub
1. **Settings → Pages → Build and deployment → Source: GitHub Actions.**
2. Push to `main` (or open **Actions → Build and publish website → Run workflow**). The first build takes about 4 minutes.
3. **Settings → Pages → Custom domain:** enter `finknackadvisors.com`, Save, then tick **Enforce HTTPS** once the DNS check passes.

The site lives at **https://finknackadvisors.com**. The domain is set in the `CNAME` file at the repo root; delete that file to serve the site from `https://krish-hero2002.github.io/website_finknack/` instead.

## Namecheap DNS (Domain List → Manage → Advanced DNS)
Delete the default parking records, then add:

| Type  | Host | Value |
|-------|------|-------|
| A     | @    | 185.199.108.153 |
| A     | @    | 185.199.109.153 |
| A     | @    | 185.199.110.153 |
| A     | @    | 185.199.111.153 |
| CNAME | www  | krish-hero2002.github.io. |

## Contact form → Google Sheets
1. Create a Google Sheet → **Extensions → Apps Script** → paste `docs/google-sheets-script.gs`.
2. Run `setup` once, then **Deploy → New deployment → Web app** (Execute as: Me, Who has access: Anyone).
3. Paste the Web app URL (ends in `/exec`) into `formEndpoint` in `lib/config.dart` and push.

Every query and callback request then arrives as a neat row: date, reference, type, name, email, phone, service, message, status dropdown and follow-up notes.

## Changing content
| What | Where |
|---|---|
| Phone, email, address, hours, WhatsApp, social links, form URL | `lib/config.dart` |
| Team members | `lib/data/team.dart` |
| Services (604) | `assets/data/services.json` |
| Blog posts | `assets/data/posts.json` |
| Service card photos | `assets/images/cards/<area>.webp` |
| Colours and fonts | `lib/theme.dart` |
| 3D globe scene | `web/hero/index.html` |

## Run locally
```bash
flutter pub get
flutter run -d chrome
```
