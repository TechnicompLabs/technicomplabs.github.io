# Technicomp Labs

Source for [technicomplabs.io](https://technicomplabs.io/). GitHub Pages builds this site with Jekyll. The theme uses local fonts, photographs, inline SVG illustrations and CSS. It follows the reader's light or dark appearance setting and does not require JavaScript.

## Local preview and checks

```sh
bundle install
bundle exec jekyll serve --livereload
```

Open [the local preview](http://localhost:4000/). Add `--drafts` to include work from `_drafts/`.

```sh
bundle exec jekyll build --safe
bundle exec ruby _checks/links.rb
```

The checker validates internal pages, fragments and assets. It also checks GitHub file and directory links against any notebook checkouts beside the website repository. To use a different parent directory, run `bundle exec ruby _checks/links.rb _site /path/to/projects`. It reports missing checkouts and skips those notebooks. It does not make HTTP requests or verify the published branch.

## Editorial voice

Describe the lab’s work in the third person on the homepage and research pages. On the software and facilities pages, lead with what a system does and distinguish its current configuration from plans. Attribute personal decisions and professional work to Paul D. Martin, Ph.D.

Use the first person singular in the lab notes, research notebooks, personal introduction on About and signed reflections on the collection. Keep post excerpts descriptive since they also appear on the homepage. Reserve “we” for actual collaborations.

## Organization

- `_data/navigation.yml` controls the main navigation. Keep existing permalinks when changing labels. The Software index uses `/projects/` and the lab notes use `/blog/`.
- `_pages/research.md` lists the research programs in display order. Each card opens a page with `layout: program` under `/research/`. The program page supplies the card title and photograph. Keep older fragment IDs so bookmarks continue to work.
- On each program page, `projects` lists whole pages on this site. The `records` list identifies notebook entries on GitHub by title, notebook key and path. A project within Research can set `program` to its parent URL for a link back.
- `_data/work.yml` lists the projects on the homepage. Each `art` value names an illustration in `_includes/` without its extension.
- `_data/notebooks.yml` supplies the notebook directory and the repository URLs used throughout the site. Each notebook entry supplies its GitHub URL, summary and section links relative to that repository. The research pages use the same repository URLs.
- `_data/qwen.yml` contains the prompt lengths and timings from the [December 8 measurement](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/Lab%20Log/2026-12-08-macbook-qwen4-35b-benchmark.md). The same chart appears on the homepage and in the note.

## Software releases

Create a page in `_pages/` for each application when it is ready to announce. The Software index lists pages marked with `software_type: application` alphabetically. The section stays hidden until the first application appears. Use `published: false` while drafting.

```yaml
---
title: Application name
permalink: /software/application-name/
section: Software
software_type: application
subtitle: A brief description of what the application does.
published: false
---
```

The [Benchtop overview](https://technicomplabs.io/benchtop/) retains its own URL. Set `benchtop_site.live` in `_config.yml` when the separate distribution website is available. The background images are from [benchtop-branding](https://github.com/TechnicompLabs/benchtop-branding), licensed under [CC BY-SA 4.0](assets/images/COPYING.artwork.txt).

## Lab notes

Add `_posts/YYYY-MM-DD-slug.md` with the date of the work described. The URL will be `/blog/YYYY/MM/slug/`. Use a topic slug from `_data/topics.yml`.

```yaml
---
title: Title of the experiment
excerpt: A short description of the observation or result.
topics: [systems]
---
```

## Photographs to add

- Capture a clean Benchtop desktop and Agama session. Record the build and GNOME version with the images.
- Photograph Galactus from the open side in diffuse light, including all four GPUs and their cooling.
- For a restoration entry, record the machine model, original configuration, upgrades and measurements with the bench photographs.
