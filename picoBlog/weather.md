---
layout: api
title: Weather
permalink: /weather/
---

<div class="container my-4" style="max-width: 1200px;">
  <div class="row g-2">
    <div class="col-12 col-md-6 col-lg-3">
      <label for="stationSelect" class="form-label fw-semibold">Station</label>
      <select id="stationSelect" class="form-select"></select>

      <div id="stationLocation" class="form-text mt-2">
        Location: -
      </div>
    </div>
    <div class="col-12 col-md-4">
      <label for="granularitySelect" class="form-label fw-semibold">Granularity</label>
      <select id="granularitySelect" class="form-select w-100">
        <option value="mixed">Mixed</option>
        <option value="raw">Raw</option>
        <option value="hour">Hourly summaries</option>
        <option value="day">Daily summaries</option>
        <option value="month">Monthly summaries</option>
        <option value="year">Anual summaries</option>
      </select>
    </div>
    <div class="col-12 col-md-4">
      <label for="timezone" class="form-label fw-semibold">Timezone</label>
      <select id="timezone" class="form-select"></select>
    </div>

    <div class="col-12 col-md-8">
      <label for="fieldsSelect" class="form-label">Fields to show</label>
      <select id="fieldsSelect" multiple></select>
    </div>
  </div>

  <div class="row g-2 mt-2">
    <div class="col-12 col-md-6">
      <input id="startTimestamp" type="text" class="form-control" placeholder="Inicio">
    </div>
    <div class="col-12 col-md-6">
      <input id="endTimestamp" type="text" class="form-control" placeholder="Fin">
    </div>
  </div>

  <div class="mt-3 mb-4">
    <button id="searchBtn" class="btn btn-primary w-100 w-md-auto">Search</button>
  </div>

  <div id="messages" class="mb-3"></div>
  <div id="results" class="row g-3"></div>
</div>

<footer class="bg-light text-center text-muted py-4 mt-5 border-top">
  <div class="container">
    <small>
      All weather data provided on this website is licensed under
      <a href="https://creativecommons.org/publicdomain/zero/1.0/" target="_blank">CC0 1.0</a>.
    </small>
  </div>
</footer>
