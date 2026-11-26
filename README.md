# Savings tracker

This is a static HTML, CSS, and JavaScript website. It has no React, Vite, package installation, or build step. Vercel can host the project directly from this folder.

Savings are saved in the current browser by default. To sync the same account across devices, configure Supabase using the steps below. The Supabase public anon key is designed to be included in a browser app; the database row-level security policies in `supabase-schema.sql` ensure each signed-in account can access only its own savings.

## Set up cloud sync

1. Create a free project at [supabase.com](https://supabase.com/). Choose a strong database password and keep it private.
2. In the Supabase project, open **SQL Editor**, create a query, paste in `supabase-schema.sql`, and run it.
3. In **Project Settings → API**, copy the **Project URL** and the **anon/public key**. Do not use or publish a `service_role` or secret key.
4. In `index.html`, find `window.SAVINGS_CLOUD_CONFIG` near the bottom and replace the two `YOUR_...` placeholders with the project URL and public anon key.
5. In **Authentication → Providers → Email**, make sure email OTP sign-in is enabled. In **Authentication → Email Templates → Magic Link**, use `{{ .Token }}` in the message so the email contains the code requested by the site.
6. Supabase's built-in email sender has tight limits and is for testing; configure a trusted custom SMTP provider for dependable daily sign-in codes.
7. Open the existing local site in the browser that has your current savings, choose **Set up cloud sync**, and sign in. This copies that browser's saved data to your account before deployment. If needed, use **Download savings backup** on the old site and **Import a backup from another browser** on the deployed site.
8. Use the same email to sign in on each device. The public website loads and saves the cloud account's data.

Local browser saving continues to work if cloud sync is not configured or temporarily unavailable. A failed cloud update is reported in the sync dialog; the local copy remains saved.

## Deploy on Vercel using GitHub

1. Create a GitHub account if you do not already have one, then create a **private** repository (for example, `savings-tracker`).
2. After setting the Supabase values in `index.html`, from this project folder open PowerShell and run:

   ```powershell
   git add index.html
   git commit -m "Configure savings tracker cloud sync"
   git remote add origin https://github.com/YOUR_GITHUB_NAME/savings-tracker.git
   git push -u origin main
   ```

   This folder is already prepared as a Git repository on `main`. Replace `YOUR_GITHUB_NAME` with your GitHub username. GitHub may ask you to sign in or authorize Git Credential Manager.
3. Sign in at [vercel.com](https://vercel.com/) using GitHub. Choose **Add New → Project**, import the `savings-tracker` repository, and leave the framework preset as **Other**. There is no build command; deploy the project root (the folder containing `index.html`).
4. Select **Deploy**. Vercel will show the public HTTPS address when deployment finishes. Bookmark it on your laptop and open the same address on your iPhone.
5. Any future `git push` to `main` triggers a new deployment at the same Vercel address. The Supabase database and its sign-in account keep the savings data shared between devices.

Keep the GitHub repository private if you prefer not to publish the source. Never commit Supabase secret or `service_role` keys.
