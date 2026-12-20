# Costmers

A customer, team-task and file system for a small web studio: dashboard and reports, a customer pipeline (Found, Messaged, Replied, Meeting, Won, Lost), LinkedIn import, a task board for the CEO and CTO, and file uploads per customer.

It is a plain HTML page (`index.html`) with no build step. Data, logins and files live in **Supabase** (free plan). The page can be hosted free on **Vercel**, **Netlify** or **GitHub Pages**.

## 1. Create the Supabase project (10 minutes)

1. Sign up at https://supabase.com and click **New project**. Pick a region close to you (for example Frankfurt or Mumbai) and save the database password.
2. Open **SQL Editor > New query**, paste everything from `supabase/schema.sql`, and click **Run**.
3. Open **Authentication > Sign In / Providers > Email** and turn **off** "Allow new users to sign up". Only people you invite can get in.
4. Open **Authentication > Users > Add user > Create new user** and create an account for each team member (email and password). Tick "Auto confirm user".
5. Open **Project Settings > API** (or **Data API**). Copy the **Project URL** and the **anon public** key into `config.js`. Commit and push.

The anon key is meant to be public: the row-level security rules in `schema.sql` mean nobody can read anything without signing in. Never put the `service_role` key in this repo.

## 2. Put it online

### Option A: Vercel (works with a private repo, recommended)
1. Sign up at https://vercel.com with GitHub.
2. **Add New > Project**, choose the `costmers` repo, keep every setting as it is (Framework: Other), click **Deploy**.
3. Your site is at `https://costmers.vercel.app` (or a similar name you pick under **Settings > Domains**).

### Option B: GitHub Pages
GitHub Pages is free only for **public** repos (a private repo needs GitHub Pro). If you make the repo public: **Settings > Pages > Source: Deploy from a branch > main / (root)**. The site is at `https://<your-username>.github.io/costmers/`.

### Your own domain later
Buy a domain (about $10 a year at Cloudflare or Namecheap). In Vercel open **Settings > Domains**, add it, and copy the DNS records Vercel shows into your domain provider.

## 3. Importing from LinkedIn
In LinkedIn: **Settings > Data privacy > Get a copy of your data > Connections**. LinkedIn emails a `Connections.csv` file. In Costmers open **Customers > Import from LinkedIn** and choose the file. People already in the list are skipped.

## Files
| File | What it is |
| --- | --- |
| `index.html` | The whole app: pages, styles and code |
| `config.js` | Your Supabase project link and public key |
| `supabase/schema.sql` | Tables, security rules and the file bucket |

---

## بالعربي (مختصر)
١. سوِّ مشروع في supabase.com، وشغّل ملف `supabase/schema.sql` في SQL Editor.
٢. سكّر التسجيل العام، وأضف حسابات الفريق من Authentication > Users.
٣. حط Project URL و anon key في `config.js`.
٤. اربط الريبو في vercel.com واضغط Deploy، ويصير موقعك على costmers.vercel.app.
