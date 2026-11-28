#import "@preview/arkheion:0.1.2": arkheion, arkheion-appendices

#show: arkheion.with(
  title: "Porfolio",
  custom-authors: [
  #align(center, "Lucas Laroye

    https://github.com/LucasLrye")
],
  abstract: [
  The different project were realized with the goal to: \ \
  Realized project which can be usefull to me or someone else. \
  Learn programming. \
  ],
  date: "2026",
)

#pagebreak()
#outline(
  title: [Sommaire],
  indent: auto,
)
#pagebreak()

= Introduction
Once my education was finished, I want to learn programming much more than what I was taught.
First, I looked some easy way to get confortable with the syntax by solving problem with https://www.codingame.com/.
Then, I decided to get out of the tutorial hell to learn programming.

When I was a kid, I had a raspberry and followed mooc to create traffic light with LED.
But a raspberry is huge, so I decided to buy an ESP32, which was smaller and had already some nice feature,
such as WIFI or Bluethooth.

I started to followed and test some example which were provided on the Github of esp-idf, which allow me to be at a lower leve,
than just using Arduino, and FreeRTOS as an OS.

From there, I had to choose a project thoughfully, find something which allow me to devellop my knowledge
and not meaningless.

== Luminous alarm clock
 A box which can display the time, with a luminous alarm which can be enable or disable.
The display can be turn off to avoid having light during the night.

#figure(
  image("luminous_alarm_clock.jpg", width: 80%),
  caption: [
    Luminous alarm clock
  ],
)

=== Objectif

==== Product
 Realize a luminous alarm which increase the light gradually once the hour set is closer.
Being able to set the alarm; enable/disable and set a wake up time.
Being able to see the time of the day (year, month, day, hours, minute) on a screen.
Being able to power off the screen.

==== Personnal
 Learn C language.
Use an embedded platform, ESP32.
Learn new skills.
Build something usefull.

==== Architecture
==== Hardware
 Below the hardware chose I made and why:
  - Wooden box: aesthetic and easily realisable at home by using raw wood and saw.
  - Several blues Leds: blue light in the morning helps align your circadian rhythm with natural daylight and promotes wakefulness.
  - ESP32: cheap and complete embedded platform, wide possibility by being a microcontroller, provides WiFi and Bluethooth.
  - 3 push buttons: easy to use to set and enable/disable the alarm.
  - Display screen: I took a cheap LCD screen which allow me to display text and with an I2C protocol.
  - Switch: The display screen that I use can't be turn off by software, I added a switch as a solution to be able to power off the screen.

==== Software
 I used #link("https://docs.espressif.com/projects/esp-idf/en/stable/esp32/get-started/index.html")[ESP-IDF] because it is the SDK open source solution provide for ESP32 chips.
ESP-IDF allows me to use #link("https://www.freertos.org/")[FreeRTOS] to handle concurrent tasks and it come with example to set-up WiFi or to use other periphericals.

The only external library is the LCD, command need to be send to it through an I2C protocol in order to configure and display characters.
For now, the time is fetch through NTP by using `time(&now)` with `time_t now` and then converted this timestamp into a broken-down `struct tm` time.

First step is the configuration:
  - Connection to the WiFi, the WiFi ssid and password is hard coded for now.
  - An http server is also configure and host on the ESP32.
  - LED are configure on an analog pin.
  - Push button are configure as GPIO.
  - The clock time is fetch through NTP server
  - The LCD is initialize

Then I use multitasking (with one Mutex to know if the alarm is set or not):
  - Task which connect to the NTP server, every 24 hours in case some problem occurs.
  - Task to handle button, every second, the state of every button is fetch and action are made according to is it pressed or not.
  - Task to display the time on the LCD, it handle 3 states:
    - The LCD is ON (== the communication is working well) and it is the first epoch, then directly display the current time.
      The task will be trigger in the next second, then a delay is compute to wait the number of second before the next minute, in order to have a clean update when a new minute is incremented.
    - The LCD is ON and it's not the first epoch, the task is running at 1 minute and the time is fetch and display with a new value.
    - The LCD is OFF, which means there is a communication at the software level, but at the hardware level, it  means the LCD isn't power anymore.
      In this case, the task is running at 1 second to check if the LCD turns back on.
  // TODO:
  - Task to handle the alarm (i.e. the Leds)


=== Problem
=== Future scope

Add a buzzer.
Use a JSON to enter WiFi ssid and password.
Add an https server to display T°, weather and some other nice things to have in the morning.
Change CMake to use a better build system (meson ?)

== Gym app

#rect(
  stroke: 0.5pt + luma(120),
  inset: 10pt,
  radius: 4pt,
  width: 100%,
  lorem(20),
)


== Gym application
=== Objectif
=== Design
==== Architecture
==== Hardware
==== Software
=== Problem
=== Future scope

= Conclusion & Future Scope
