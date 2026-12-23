---
layout: default
title: AI & Emerging Tech News
---

# AI & Emerging Tech News
[← Back to Portfolio](https://hafizhaseeb.me)

<ul>
  {% for post in site.posts %}
    <li>
      <small>{{ post.date | date: "%b %-d, %Y" }}</small> —
      <a href="{{ post.url | relative_url }}">{{ post.title }}</a>
      <p>{{ post.description }}</p>
    </li>
  {% endfor %}
</ul>
