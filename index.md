---
layout: default
title: AI & Emerging Tech News
description: Daily Artificial Intelligence news, frontier model releases, developer tools, and technology analysis.
---

<h1>AI &amp; Emerging Tech News</h1>
<p class="newsroom-intro">Primary-source reporting and technical analysis on frontier AI models, developer tooling, cybersecurity, and industry shifts.</p>

{% if site.posts.size > 0 %}
  <ul class="post-list">
    {% for post in site.posts %}
      {% assign words = post.content | number_of_words %}
      {% assign minutes = words | divided_by: 200 %}
      {% if minutes < 1 %}{% assign minutes = 1 %}{% endif %}
      <li>
        <div class="post-meta">
          <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%b %-d, %Y" }}</time>
          · {{ minutes }} min read
          {% if post.categories.size > 0 %}
            · {{ post.categories | first }}
          {% endif %}
        </div>
        <h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>
        <p class="post-excerpt">{{ post.description | default: post.excerpt | strip_html | truncatewords: 30 }}</p>
      </li>
    {% endfor %}
  </ul>
{% else %}
  <p>No articles published yet. Check back soon.</p>
{% endif %}
