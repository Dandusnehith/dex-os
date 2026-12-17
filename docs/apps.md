---
title: Applications
permalink: /apps/
description: Meet the ten native Qt applications included with DEX OS and explore their source code.
---
<section class="wrap band">
  <div class="label">The DEX suite</div>
  <h1>Ten native apps.</h1>
  <p class="lead">Each app has its own build and Debian package. Select a name to see the code behind it.</p>
  <div class="catalog">
    {% for app in site.data.apps %}
    {% assign key = app.name | remove: 'DEX ' | downcase %}
    <article id="{{ key }}">
      <img width="62" height="62" src="{{ '/assets/icons/' | append: key | append: '.svg' | relative_url }}" alt="">
      <div><h2><a href="{{ site.repo_url }}/tree/main/{{ key }}">{{ app.name }} ↗</a></h2><p>{{ app.description }}</p></div>
    </article>
    {% endfor %}
  </div>
  <a class="button ink" href="{{ '/download/' | relative_url }}">Try Graphite R2 →</a>
</section>
