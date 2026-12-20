---
layout: default
title: Gallery
description: とまが撮影したお気に入り写真ギャラリーです。
og_image: /images/ogp_gallery.png
og_image_width: 1200
og_image_height: 600
permalink: /gallery.html
---

# Gallery

ここは、とまが撮影した、お気に入り写真をアルバムごとに載せています。

<hr class="hr3">
<hr class="hr2">

{% assign albums = site.albums | sort: "order" | reverse %}
<ul class="album-grid">
{% for a in albums %}
  {% assign count = a.photos.size | default: 0 %}
  {% for s in a.sections %}{% assign count = count | plus: s.photos.size %}{% endfor %}
  <li class="album-card">
    <a class="album-link" href="{{ a.url }}">
      <img class="album-cover" src="/photo/{{ a.folder }}/thumb/{{ a.cover }}" alt="" loading="lazy" decoding="async">
      <span class="album-title">{{ a.title }}</span>
      <span class="album-meta">{% if a.period %}{{ a.period }}・{% endif %}{{ count }}枚</span>
    </a>
  </li>
{% endfor %}
</ul>

<a href="#top" class="pagetop">
  <img src="/top2.png" alt="Page Top">
</a>
