import { defineConfig } from 'astro/config';

// The site is served from the root of undonescience.github.io. With a custom
// domain, set SITE_URL in the site workflow.
export default defineConfig({
  site: process.env.SITE_URL || 'https://undonescience.github.io',
  base: process.env.BASE_PATH || '/',
  trailingSlash: 'always',
  devToolbar: { enabled: false },
  // Articles that changed slug: keep the old address working.
  redirects: {
    '/articles/repairing-a-replication-package/': '/articles/updating-a-replication-package/',
    '/es/articles/repairing-a-replication-package/': '/es/articles/updating-a-replication-package/',
  },
});
