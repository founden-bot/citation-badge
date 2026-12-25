# 个人主页上的引用数据，每周自动更新

[English](README.md)

在自己的主页上显示被引次数和 h 指数，之后每周自动重新统计。只需要一个 ORCID iD：不用 Google Scholar 爬虫，不用 GitHub Action，不用代理，也不用 API 密钥。

[![示例：Donna Strickland 的公开记录](https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg?list=all)](https://frontierresearch.co/record/0000-0003-2925-5413?list=all)

*示例数据来自 Donna Strickland 的公开学术记录。*

把下面代码里的 `0000-0003-2925-5413` 换成你自己的 ORCID iD。也可以先在[设置页面](https://frontierresearch.co/citation-badge?utm_source=github&utm_medium=readme-zh)查看你的数据，页面会生成写好的代码；没有 ORCID iD 时可以按姓名查找。

## AcadHomepage：替换失效的 Google Scholar 徽章

用 [AcadHomepage](https://github.com/RayeRen/acad-homepage.github.io) 搭建的主页，引用徽章读取的是定时脚本从 Google Scholar 抓取后写入的文件。一旦 Google Scholar 拦截脚本，或者仓库 60 天没有提交、GitHub 自动停用定时任务，数字就不再变化。在 `_pages/about.md` 中，把以 `{% assign url` 开头的那一行换成：

```liquid
{% assign url = "https://frontierresearch.co/api/figure/0000-0003-2925-5413.json?badge=citations" %}
```

再从徽章地址中删去 `&logo=Google%20Scholar`，因为数据改由 OpenAlex 统计。`badge=h` 显示 h 指数，`badge=i10` 显示 i10 指数。其他使用 [shields.io endpoint](https://shields.io/badges/endpoint-badge) 徽章的页面，把同一地址填作 `url` 即可。

第一次打开时会显示 "not counted yet"，一两分钟后即可看到数字；shields.io 自己的缓存可能再晚几分钟。

## Markdown（GitHub 个人主页、Owlstown、Jekyll、Hugo、Quarto）

```markdown
[![Citation record](https://frontierresearch.co/api/figure/0000-0003-2925-5413.svg)](https://frontierresearch.co/record/0000-0003-2925-5413)
```

在 [Owlstown](https://www.owlstown.com) 中添加 **Markdown** 模块并粘贴上面一行即可。在 GitHub README 中，也可以用 `<picture>` 自动适配浅色与深色模式。

## LaTeX 简历与 Overleaf

每条记录同时提供 LaTeX 宏文件（`\cvcitations`、`\cvhindex`、`\cvindependentcitations`、`\cvcitationsdate`、`\cvcitationline`）：

```
https://frontierresearch.co/api/figure/0000-0003-2925-5413.tex
```

在 **Overleaf** 中选择 **New File -> From External URL** 添加为 `citations.tex`，在导言区写 `\input{citations}`，投递简历前点 **Refresh** 即可更新。本地 **TeX Live / MiKTeX** 可直接使用 [cvcitations](https://github.com/founden-bot/cvcitations) 宏包。年度引用卡片与年报段落见 [Your Year in Citations](https://frontierresearch.co/year-in-citations?utm_source=github&utm_medium=readme-zh)。

## HTML：用页面自己的字体显示一行文字

```html
<a href="https://frontierresearch.co/record/0000-0003-2925-5413" data-frontier="0000-0003-2925-5413">Citation record</a>
<script async src="https://frontierresearch.co/figure.js"></script>
```

## 统计口径

- 被引次数来自 [OpenAlex](https://openalex.org)，任何人都可以核对，显示时会注明来源和日期。通常比 Google Scholar 略低，因为后者还统计学位论文、幻灯片等文档。
- 默认只统计你 ORCID 记录里的论文。如果记录为空，或只收录了很少一部分（不到十分之一），则统计 OpenAlex 归到你名下的全部论文；加上 `list=all` 也是如此。如果 OpenAlex 把同名作者的论文也算给了你，请补全 ORCID 记录并使用 `list=orcid`。
- 数据库有时会重新归并论文，数字会突然下降。下降一成或以上时，页面会先保留原来的数字及其日期，新数字持续三周后才更新。
- 不设置 cookie，不记录访客信息。

由 [Frontier](https://frontierresearch.co?utm_source=github&utm_medium=readme-zh) 制作并提供，免费，无需注册。有问题请在本仓库提 issue，中文英文都可以。
