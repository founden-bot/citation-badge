# Citation figure for a researcher's homepage

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25639261.svg)](https://doi.org/10.5281/zenodo.25639261)

[中文说明](README.zh-CN.md)

Your citation count and h-index on your own website, counted again every week by itself. It needs your ORCID iD and nothing else: no Google Scholar script, no GitHub Action, no proxy, no API key.

[![Example: the public record of Donna Strickland](https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg?list=all)](https://frontierresearch.co/record/0000-0003-2925-5413?list=all)

*An example, from Donna Strickland's public record.*

Replace `0000-0003-2925-5413` with your own ORCID iD in any of these. The [set-up page](https://frontierresearch.co/citation-badge?utm_source=github&utm_medium=readme) shows your figure first and writes the lines for you, and it takes a name if you have no ORCID iD.

## With a map of who cites you

Add `map=1` and the same figure carries a world map of the cities whose researchers cite you. Your own and your co-authors' papers are left out.

[![Who cites Donna Strickland, on a map](https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg?list=all&map=1)](https://frontierresearch.co/record/0000-0003-2925-5413?list=all&map=1)

```markdown
[![Who cites my work](https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg?map=1)](https://frontierresearch.co/record/0000-0003-2925-5413?map=1)
```

To look at the map closely, see the universities in a city, or download it as an image, open it on the [citation map page](https://frontierresearch.co/citation-map?utm_source=github&utm_medium=readme). It also maps a single paper from its DOI.

## Markdown: a GitHub profile, Owlstown, Jekyll, Hugo, Quarto

```markdown
[![Citation record](https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg)](https://frontierresearch.co/record/0000-0003-2925-5413)
```

On [Owlstown](https://www.owlstown.com), add a **Markdown** block and paste that line. On a GitHub profile README, use `<picture>` to follow each reader's light or dark mode automatically:

```html
<a href="https://frontierresearch.co/record/0000-0003-2925-5413">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg?theme=dark" />
    <img src="https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg" alt="Citation record" />
  </picture>
</a>
```

## HTML: a line in your page's own type

```html
<a href="https://frontierresearch.co/record/0000-0003-2925-5413" data-frontier="0000-0003-2925-5413">Citation record</a>
<script async src="https://frontierresearch.co/figure.js"></script>
```

Or keep one number current inside a sentence you write yourself:

```html
My work has been cited <span data-frontier="0000-0003-2925-5413" data-value="citations"></span> times.
<script async src="https://frontierresearch.co/figure.js"></script>
```

## Google Sites, Squarespace, Notion, Wix

In Google Sites choose Insert, then Embed. The window opens on **By URL**, which takes only an address: click **Embed code** beside it, then paste this (Squarespace takes the same line in a Code block):

```html
<iframe src="https://frontierresearch.co/embed/record/0000-0003-2925-5413" title="Citation record" width="100%" height="130" style="border:0" loading="lazy"></iframe>
```

In Google Sites, write `height="100%"` instead: the figure then fits itself to the box you draw. Make the box no more than four times as wide as it is high, because a phone keeps those proportions.

Notion and Wix take the address alone:

```
https://frontierresearch.co/embed/record/0000-0003-2925-5413
```

## In place of a Google Scholar badge

Homepages made from [AcadHomepage](https://github.com/RayeRen/acad-homepage.github.io) read their citation badge from a file that a scheduled Scholar script writes. The number stops moving when Scholar blocks the script, and when GitHub switches the schedule off after 60 days without a commit. In `_pages/about.md`, replace the line that starts with `{% assign url` by this one, and take `&logo=Google%20Scholar` out of the badge, since the count is then OpenAlex's:

```liquid
{% assign url = "https://frontierresearch.co/api/figure/0000-0003-2925-5413.json?badge=citations" %}
```

The first view says "not counted yet"; the number is there a minute or two later, or a few minutes more where shields.io keeps its own copy. `badge=h` gives the h-index, `badge=i10` the i10-index. For any other page with a [shields.io endpoint badge](https://shields.io/badges/endpoint-badge), give the same address as its `url`.

## Jekyll include and Hugo shortcode

Copy [`citation-figure.html`](jekyll/_includes/citation-figure.html) into `_includes`, then:

```liquid
{% include citation-figure.html orcid="0000-0003-2925-5413" show="citations,h" %}
```

Copy [`citation-figure.html`](hugo/layouts/shortcodes/citation-figure.html) into `layouts/shortcodes`, then:

```
{{< citation-figure orcid="0000-0003-2925-5413" show="citations,h" >}}
```

## Quarto

```bash
quarto add founden-bot/citation-badge
```

```
{{< citation-figure 0000-0003-2925-5413 >}}
My work has been cited {{< citation-figure 0000-0003-2925-5413 value="citations" >}} times.
{{< citation-figure 0000-0003-2925-5413 as="card" show="citations,h" >}}
```

In PDF and Word it becomes a link to the same record.

## LaTeX CV and Overleaf

Every figure is also served as a file of LaTeX commands (`\cvcitations`, `\cvhindex`, `\cvitenindex`, `\cvindependentcitations`, `\cvcitingcountries`, `\cvcitationsdate`, `\cvcitationline`):

```
https://frontierresearch.co/api/figure/0000-0003-2925-5413.tex
```

On **Overleaf**, add it via **New File -> From External URL** (named `citations.tex`), then `\input{citations}` in your preamble and press **Refresh** before sending your CV. With **TeX Live or MiKTeX**, the [cvcitations](https://github.com/founden-bot/cvcitations) package fetches and caches the file automatically.

For an annual report paragraph and a shareable card of a single calendar year, see [Your Year in Citations](https://frontierresearch.co/year-in-citations?utm_source=github&utm_medium=readme).

## Choosing what it shows

Add `show=` with up to four, in the order you want them (`data-show` in HTML):

| Name | What it is |
| --- | --- |
| `citations` | Citations of the papers counted |
| `h` | h-index |
| `i10` | i10-index |
| `independent` | Citing papers by people who never wrote one of the papers with you |
| `countries` | Countries those independent papers come from |
| `papers` | Papers counted |
| `top10` | Papers among the 10% most cited of their field and year |
| `fwci` | Average field-weighted citation impact, shown only from 1.0 up |

`theme=dark` is for a dark page. The papers counted are the ones on your ORCID record. If that record is empty, or holds under a tenth of what OpenAlex lists for you, every paper OpenAlex lists is counted instead; `list=all` asks for that outright. If OpenAlex has given you a namesake's papers, complete your ORCID record and use `list=orcid`.

## What it counts, and what happens when a number falls

- Citations are counted in [OpenAlex](https://openalex.org), an open catalogue anyone can check. The figure names its source and its date. The number is usually somewhat lower than Google Scholar's, which also counts theses, slides and other documents.
- A figure is counted again every week once a page shows it. If a count cannot be read, the last one stays up under its own date.
- An index sometimes regroups papers, and a count drops overnight. When it falls by a tenth or more, the page keeps the last figure, with its date, until the lower one has held for three weeks.
- It sets no cookie and records nothing about your visitors. Frontier notes which site shows a figure, so it knows which ones to keep counting.

The figures are made and served by [Frontier](https://frontierresearch.co?utm_source=github&utm_medium=readme), free and without an account. If a paper is missing or is not yours, correct your ORCID record and the next count follows it. For anything else, open an issue here.
