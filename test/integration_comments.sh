#!/usr/bin/env bash
set -euo pipefail

giscus_post="_posts/2022-01-01-giscus-comments.md"
disqus_post="_posts/2015-01-01-disqus-comments.md"

if [[ -e "${giscus_post}" || -e "${disqus_post}" ]]; then
  echo "comments integration fixture path already exists" >&2
  exit 1
fi

tmp_dir="$(mktemp -d)"
tmp_override="${tmp_dir}/comments-test-override.yml"
tmp_site="${tmp_dir}/site"

cleanup() {
  rm -f "${giscus_post}" "${disqus_post}"
  rm -rf "${tmp_dir}"
}
trap cleanup EXIT

cat >"${giscus_post}" <<'POST'
---
layout: post
title: Giscus comments integration
date: 2022-01-01 00:00:00 +0000
giscus_comments: true
---
Temporary fixture for the comments integration test.
POST

cat >"${disqus_post}" <<'POST'
---
layout: post
title: Disqus comments integration
date: 2015-01-01 00:00:00 +0000
disqus_comments: true
---
Temporary fixture for the comments integration test.
POST

cat >"${tmp_override}" <<'YAML'
giscus:
  repo: alshedivat/al-folio
  repo_id: R_kgDOExample
  category: Comments
  category_id: DIC_kwDOExample
YAML

bundle exec jekyll build --config "_config.yml,${tmp_override}" -d "${tmp_site}" >/dev/null

giscus_page="${tmp_site}/blog/2022/giscus-comments/index.html"
disqus_page="${tmp_site}/blog/2015/disqus-comments/index.html"

grep -q 'https://giscus.app/client.js' "${giscus_page}"
if grep -q 'giscus comments misconfigured' "${giscus_page}"; then
  echo "unexpected giscus misconfiguration warning in ${giscus_page}" >&2
  exit 1
fi

grep -q 'id="disqus_thread"' "${disqus_page}"
grep -q '.disqus.com/embed.js' "${disqus_page}"

echo "comments integration checks passed"
