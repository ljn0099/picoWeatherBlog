---
layout: api
title: Weather
permalink: /weather/
---

<style>
  .form-control,
  .form-select {
    background-color: #1e1e1e;
    color: #fff;
    border-color: #444;
  }

  .form-control:focus,
  .form-select:focus {
    background-color: #1e1e1e;
    color: #fff;
    border-color: #6ea8fe;
    box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.2);
  }

  .form-control::placeholder {
    color: #888;
  }

  .form-select option {
    background-color: #1e1e1e;
    color: #fff;
  }

  #stationLocation {
    color: #aaa !important;
  }

  /* Choices.js - dark theme */
  .choices {
    color: #fff;
  }

  .choices__inner {
    background-color: #1e1e1e !important;
    color: #fff !important;
    border: 1px solid #444 !important;
    border-radius: 0.375rem !important;
    min-height: 38px;
  }

  .choices.is-focused .choices__inner,
  .choices.is-open .choices__inner {
    background-color: #1e1e1e !important;
    color: #fff !important;
    border-color: #6ea8fe !important;
    box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.2);
  }

  .choices__list--dropdown,
  .choices__list[aria-expanded] {
      background-color: #1e1e1e !important;
    color: #fff !important;
    border: 1px solid #444 !important;
  }

  .choices__list--dropdown .choices__item,
  .choices__list[aria-expanded] .choices__item {
    background-color: #1e1e1e !important;
    color: #fff !important;
  }

  .choices__list--dropdown .choices__item--selectable.is-highlighted,
  .choices__list[aria-expanded] .choices__item--selectable.is-highlighted {
    background-color: #333 !important;
    color: #fff !important;
  }

  .choices__list--multiple .choices__item {
    background-color: #0d6efd !important;
    border-color: #0d6efd !important;
    color: #fff !important;
  }

  .choices__input {
    background-color: #252525 !important;
    color: #fff !important;
    border-bottom: 1px solid #444 !important;
  }

  .choices__input::placeholder {
    color: #888 !important;
  }

  .choices__placeholder {
    color: #888 !important;
    opacity: 1 !important;
  }

  .choices[data-type*="select-one"]::after {
    border-color: #aaa transparent transparent transparent;
  }

  .choices[data-type*="select-one"].is-open::after {
    border-color: transparent transparent #aaa transparent;
  }
</style>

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

<div class="container text-center mb-4">
  <small>
    All weather data provided on this website is licensed under
    <a
      href="https://creativecommons.org/publicdomain/zero/1.0/"
      target="_blank"
      rel="noopener noreferrer"
    >
      CC0 1.0
    </a>.
  </small>
</div>
