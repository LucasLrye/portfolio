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
 A box which can display the time, with an luminous alarm which can be enable.

=== Objectif
=== Design
==== Architecture
==== Hardware
==== Software
=== Problem
=== Future scope

== Gym app

#rect(
  stroke: 0.5pt + luma(120),
  inset: 10pt,
  radius: 4pt,
  width: 100%,
  lorem(20),
)

= Conclusion & Future Scope
