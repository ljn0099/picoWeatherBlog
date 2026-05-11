---
layout: page
title: About
permalink: /
---

PicoWeather is an open source and free to use infraestructure of weather stations.

The project consists primarilly three parts:
1. [picoWeatherAPI](https://github.com/ljn0099/picoWeatherAPI) A rest API written in C with libmicrohttpd, its main propouse is
to give a secure json interface to the data stored in the [picoWeatherDB](https://github.com/ljn0099/picoWeatherDB) doing the authentication,
account and station creation, dinamic queries for the data... You can find the openapi docs [here](https://github.com/ljn0099/picoWeatherAPI/blob/main/openapi.yaml). It is hosted on <https://api.picoweather.net/>

2. [picoWeatherCollector](https://github.com/ljn0099/picoWeatherCollector) This is a mosquitto plugin that recieves
all the data from the weather station and it is run server-side, it communicates with the station via mqtt and protobuf encoding
it autheticates the station and storing the data on the [picoWeatherDB](https://github.com/ljn0099/picoWeatherDB).
It is hosted on mqtt.picoweather.net.

3. [picoWeatherStation](https://github.com/ljn0099/picoWeatherStation) Is the code that the weather station runs,
it is based on the Raspberry Pi Pico using the [pico-sdk](https://github.com/raspberrypi/pico-sdk), its objetive
is to collect and process all the weather data from the sensors and send it to the collector.
