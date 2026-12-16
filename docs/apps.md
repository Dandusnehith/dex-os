---
layout: default
title: Applications
permalink: /apps/
---
<section class="section container">
  <h1>DEX applications</h1>
  <p>Ten native Qt 6 applications built and startup-tested for the next DEX OS image.</p>
  <div class="grid grid--3">
    {% for app in site.data.apps %}
      <article class="app-card">
        <div class="app-icon" aria-hidden="true">{{ app.icon }}</div>
        <h2 class="app-name">{{ app.name }}</h2>
        <p class="app-description">{{ app.description }}</p>
      </article>
    {% endfor %}
  </div>
</section>
