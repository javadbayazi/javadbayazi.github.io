# PageSpeed and CLS Investigation

Use this skill when a user shares a PageSpeed Insights report, asks why a site's performance score is low, or wants to diagnose layout shifts on an al-folio v1.x site.

## Workflow

1. Read `AGENTS.md`, `docs/ARCHITECTURE.md`, and `docs/BOUNDARIES.md` before proposing code changes.
2. Record the report URL, target page, form factor, and report date. Separate field data from Lighthouse lab data; report when either is unavailable.
3. Summarize Performance, Accessibility, Best Practices, SEO, and Core Web Vitals. Identify the limiting metric rather than assuming the overall score explains the cause:
   - CLS: unexpected movement during loading.
   - LCP: time until the largest visible content element is rendered.
   - TBT: time the main thread is blocked by long tasks between FCP and interactivity.
4. When browser access is available, open the relevant Lighthouse insight details, especially **Layout shift culprits**. Capture each listed element, selector/snippet, and shift score. Distinguish measured culprits from related diagnostics; an element listed in an insight is evidence, not by itself proof of the underlying cause.
5. Match findings against the live or built page and repository source. Inspect actual rendered HTML and relevant content/config before diagnosing. For image shifts, check whether markup reserves intrinsic dimensions; `width="100%" height="auto"` alone does not provide numeric intrinsic dimensions. For fonts or content sections, verify whether delayed font swaps, asynchronous content, or other reflow is actually occurring.
6. Route changes according to repository ownership:
   - Site-owned content, configuration, and image assets belong in this repository.
   - Shared layouts, includes, Sass, Liquid behavior, and runtime features belong in their owning gem; do not copy gem-owned runtime into this starter.
   - Check the installed gem version and whether the relevant upstream behavior has been released before claiming a site setting is effective.
7. Make only the requested, evidence-backed change. Preserve image fallbacks and aspect ratios, and use eager/high-priority loading only for the above-the-fold critical image. Do not lazy-load that image.
8. Validate with the smallest relevant documented command. For this starter, follow the commands in `AGENTS.md`; build with the repository's configured base URL. Inspect generated markup/assets to confirm the intended change actually appears.
9. Report findings with exact metrics and culprit scores, likely root cause with confidence, changes made (if any), validation commands and results, and remaining work that depends on a gem release or a fresh PageSpeed run. Do not promise a specific score increase.

## Guardrails

- Do not infer the cause of CLS from an audit label alone; confirm it against rendered markup or reproducible behavior.
- Do not treat a Lighthouse lab result as field-user data, or compare reports without noting form factor and run conditions.
- Do not edit generated `_site` output or unrelated configuration as a substitute for fixing the source.
- If the report's detailed insight is unavailable, state what could not be inspected and ask for a screenshot or accessible report details only when needed.
