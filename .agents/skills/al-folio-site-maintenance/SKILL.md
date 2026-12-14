# al-folio Site Maintenance

Use this skill when maintaining this personal website based on al-folio: upstream upgrades, sitemap/Search Console issues, PageSpeed improvements, image optimization, deployment checks, or visual-regression CI.

## Start with ownership and current state

1. Read `AGENTS.md`, `docs/ARCHITECTURE.md`, and `docs/BOUNDARIES.md`. This repository is a site fork; runtime behavior is owned by versioned gems.
2. Inspect the current branch, worktree, configured deployment URL/base URL, `Gemfile`, `_config.yml`, and relevant workflows before changing anything. Preserve unrelated local changes.
3. Route work to the correct repository:
   - Site configuration, content, and site assets belong here.
   - Shared layouts, Liquid behavior, Sass, and runtime features belong in the owning al-org-dev gem.
   - Keep `Gemfile` pins and `_config.yml` plugin activation aligned. Verify a gem release and the actual rendered output before assuming a new option is supported.
4. For upstream maintenance, compare the upstream release with local changes before rebasing or upgrading. Keep site-specific work intact, validate the resulting site, and use the repository's PR template when preparing a PR.

## Sitemap and Search Console

When diagnosing a sitemap fetch or indexing issue:

1. Check that `jekyll-sitemap` is present in both `Gemfile` and `_config.yml`'s `plugins` list.
2. Check `url` and `baseurl` against the deployment type. A `username.github.io` root site generally uses its full HTTPS origin and an empty base URL; a project site needs its project path.
3. Inspect `robots.txt` source and generated output. Ensure crawlers are allowed as intended and the sitemap URL resolves to the correct absolute URL.
4. Build the site and inspect `_site/sitemap.xml` for valid sitemap XML and expected URLs. Then check the deployed sitemap and robots file for HTTP success and correct contents; a successful local build does not prove deployment is healthy.
5. Distinguish sitemap availability from indexing outcomes. Avoid claiming Search Console has refreshed until it reports new data.

## Performance and image work

1. Use the `pagespeed-cls-investigation` skill for the detailed PageSpeed report workflow. Record page, form factor, report date, lab/field data availability, and the metric or audit that limits the result.
2. Treat CLS as a layout-stability problem, not automatically a JavaScript or download-speed problem. Expand the relevant insights, note the listed elements and shift scores, then verify the suspected cause against rendered HTML and source.
3. For image optimization, retain the original as a fallback, generate an appropriately sized modern format (often around 300–400 px for a small 2x portrait), and preserve the source aspect ratio. Set numeric intrinsic width and height so the browser can reserve layout space.
4. Load only a genuinely above-the-fold critical image eagerly; use high fetch priority when the runtime supports it. Do not lazy-load that image. Check the generated HTML to confirm the optimized source, dimensions, and priority were actually emitted.
5. Check whether a configuration field is recognized by the installed gem. A copied or reachable WebP asset is not proof that the page uses it; older runtime versions may ignore newer metadata.
6. Address measured large image-delivery savings when practical, but do not optimize bytes at the cost of layout stability or assert a score increase without a new comparable report.

## CI, deployment, and handoff

1. Follow `AGENTS.md`'s validated command set and run the smallest relevant tests first. Inspect generated files or markup for changes whose effectiveness depends on a build.
2. For Playwright visual comparisons, ensure the baseline tag is fetched from the canonical upstream repository when it is absent from the fork. Use a runner version supported by the installed Playwright release.
3. Make fixture-dependent parity tests conditional when the personal site lacks upstream demo content. Skip only comparisons that cannot be made; keep assertions active when the relevant content exists.
4. After a merge or deployment request, verify the workflow result and check the affected live pages/assets over HTTP. Do not equate a successful CI build with a successful live deployment.
5. In the handoff, summarize the source changes, exact validation results, deployment status if checked, and any remaining dependency on an upstream gem release. Do not commit, push, merge, or open a PR unless requested.
