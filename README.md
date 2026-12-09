# Barker Property

The static site lives in `site/`.

## Cloudflare Pages

Create a Git-integrated Pages project named `barkerproperty-interface` and connect the Barker Property GitHub repository. The local checkout is `barkerproperty-interface`. GitHub currently lists the repository as `barkerproperty/barkerproperty.github.io`.

| Setting | Value |
| --- | --- |
| Production branch | `pages-migration` for the cutover, then `main` |
| Framework preset | None |
| Build command | `exit 0` |
| Build output directory | `site` |

Automatic Cloudflare builds are disabled. Push changes to `main`, then run
`make publish` from this checkout. It dispatches a manual GitHub Actions
workflow that uploads the pushed site to Pages. Configure the GitHub
`production` environment with the `CLOUDFLARE_API_TOKEN` secret and
`CLOUDFLARE_ACCOUNT_ID` variable; the dev checkout needs GitHub CLI access.

### Cutover

1. Publish the `site/` layout on a `pages-migration` branch and check the generated `pages.dev` URL. Keep `main:/docs` and the GitHub Pages `CNAME` in place while it serves the live `www` site.
2. To serve the site's existing canonical URL at `https://barkerproperty.com.au/` from Pages, add the domain as a Cloudflare zone. Copy and verify the live DNS records, including any mail records, before changing nameservers. Keep the existing web records in place while the new nameservers become active.
3. Add `barkerproperty.com.au` to the Pages project under Custom domains. Once Pages serves the apex over HTTPS, redirect `www.barkerproperty.com.au` to the apex, preserving paths and query strings.
4. Once both production URLs work, merge the migration branch into `main`, switch the Pages production branch to `main`, and retire GitHub Pages.

## Local development

Keep this checkout beside `public-stack` on the development host. The development Compose override mounts `site/` read-only in the shared public ingress. With the updated `public-edge` image and `public-stack` override running, point `dev.barkerproperty.com.au` at the same development ingress as `dev.explodinglabs.com`. Caddy serves edits directly from the checkout and sends a `noindex` header on that hostname.
