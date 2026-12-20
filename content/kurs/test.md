---
title: Testseite
description: Probeseite für den H5P-Player (wird wieder gelöscht).
---

<link rel="stylesheet" href="/kurs/kurs.css">
<div class="kurs">
  <h5p-player src="/kurs/h5p/test.h5p" pack-base="/kurs/h5p-libraries/" resume
              theme-color="#4f46e5" lang="de" custom-css="/kurs/h5p-frame.css"></h5p-player>
  <div class="kurs-hinweis" hidden role="alert">
    <p>Diese Seite braucht einen normalen (nicht privaten) Browser-Tab. Bitte öffne sie noch einmal ohne privates Surfen.</p>
  </div>
  <noscript><p class="kurs-hinweis">Dieser Kurs braucht JavaScript. Bitte schalte es im Browser ein.</p></noscript>
</div>
<script type="module" src="/kurs/h5p-player/h5p-player.js"></script>
<script type="module" src="/kurs/kurs.js"></script>
