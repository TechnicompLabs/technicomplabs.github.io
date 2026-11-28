# Technicomp Labs

Source for [technicomplabs.io](https://technicomplabs.io), a Jekyll site with its own small theme (no remote theme, no JavaScript). The site uses local fonts and photographs of the lab. Dark mode follows the visitor’s system setting.

## Run locally

```bash
bundle install
bundle exec jekyll serve --livereload --drafts
```

Then open http://localhost:4000.

## Write a post

Add `_posts/YYYY-MM-DD-slug.md`:

```yaml
---
title: "Post title"
excerpt: "One or two sentences shown in the post list."
topics: [systems]
---
```

Posts publish at `/blog/YYYY/MM/slug/`. Drafts live in `_drafts/` and only build with `--drafts`.

## Pages

Top-level pages live in `_pages/` with `title`, `permalink`, and an optional `subtitle`. Navigation is `_data/navigation.yml`.

The Benchtop project overview stays at `/benchtop/`. Set `benchtop_site.live` in `_config.yml` once the separate domain serves the distribution website.

## Editorial follow-up

- Photograph Galactus from the open side of the case in diffuse light, showing all four GPUs and their cooling. Keep the uncropped original for the research and facilities pages.
- For a collection feature, select one restored machine and supply its model, original configuration, upgrades, and a bench photograph. That will support a documented restoration entry.
