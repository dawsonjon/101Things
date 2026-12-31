Junkbox Arcade - Part 2
=======================

.. raw:: html

    <iframe width="560" height="315" src="https://www.youtube.com/embed/8M-rQ7nZI7E?si=DgWimmyP7sQgGEpA" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

Last year we built the Junkbox Arcade, a simple arcade game using a Pi Pico and a cheap TFT display. So far, it has only one game, so it's time to add more! In the second part, I added five more games.


Junkbox Arcade uses a PI Pico and a cheap ILI9341 display. It's easy to build. It can easily be put into a breadboard, or it can be installed in a custom 3D-printed case. Add pictures. The details of the original build can be found in the `original article <https://101-things.readthedocs.io/en/latest/junkbox_arcade.html>`_, including:

+ the parts list

+ the circuit

+ the software

+ a 3D printed case

.. image:: images/junkbox_arcade/breadboard_build.jpg

.. image:: images/junkbox_arcade/enclosure_complete.jpg

The ILI 9341 display uses a four-wire SPI interface. It's available in two flavours: with or without touchscreen capability. If your display has the touchscreen option, you can enable it using this simple circuit.

.. image:: images/junkbox_arcade/touchscreen_circuit.png

I've shared the SPI bus between the display and the touchscreen controller, reducing the number of IO pins consumed. The driver automatically changes the SPI speed when it switches between the two. If you don't have the touch controller in your display, the games will still work using the buttons. These types of touchscreens work best if they are calibrated. The calibration process starts the first time the firmware is used, and the calibration settings are stored in flash, so you don't need to repeat it.



The software is written in pure C++, but I've used `Earle Philhower's Arduino Pico <https://github.com/earlephilhower/arduino-pico>`__ for the hardware-specific code. This makes the code much easier to port to other platforms. It even runs on a PC. I've used a thin SDL2 wrapper to emulate the TFT, buttons, and touchscreen. This type of emulation makes the software development much easier.

.. image:: images/junkbox_arcade/emulator.png

It should also be easy to port the games to other platforms, too. As long as you have a C++ compiler and a way to emulate the TFT screen and buttons, it should work out of the box. I think the cheap yellow display would be an ideal candidate. I've bought a couple of screens to try out.


Chess
-----

.. image:: images/junkbox_arcade/chess_screenshot.png

Game programming is a great way to think about how real-world problems can be represented and solved in software. This is especially true when the software actually plays the “game”. There's probably no better example than chess programming. Whole communities are dedicated to the subject. One of my favourite chess programs is `Micromax Chess by HG Müller <https://home.hccnet.nl/h.g.muller/max-src2.html>`_. It's a chess computer in just 133 lines of C code. That's under 2K characters of code. The best thing about this project is the detailed descriptions of how it works. This site is well worth checking out; it gives great insight into the world of chess programming, and I certainly learned a lot from it. I chose to port version 3.2 for my game.

I only had to make a couple of small changes. The original code had a 16-megabyte hash table, and there's no way to fit that on a microcontroller, so I had to remove it. This means that the software has to repeat its searches, so it uses more CPU to get the same result. It can still easily beat me, though. The original code had a very simple text-based interface, but it was easy to make a touchscreen-based graphical interface. The hardest part was drawing the pieces.

.. image:: images/junkbox_arcade/chess_pieces.jpg

Snake
-----

.. image:: images/junkbox_arcade/snake_screenshot.png

Sometimes the simplest games are the most playable, and they don't get much simpler than Snake. This game has been around since the 70s, but didn't gain its full popularity until the late '9s when it was included in the Nokia 3310. The game reached over 350 million users, making it one of the most popular games ever written. The key to the game's success is its simplicity, which allowed it to fit on simple hardware with a limited UI. The Nokia version has a 20x20 monochrome grid that only had two buttons to control it. In my version, I've deliberately kept things simple, using just two of the four available buttons.


Tetris
------

.. image:: images/junkbox_arcade/tetroids_screenshot.png

While Snake had a massive reach, it's still not the most popular game ever released. That title probably goes to Tetris with over 520 million sales across all its versions. Tetris contributed to the success of the Game Boy, achieving 35 million sales. In my version of this classic game, I've tried to keep to the feel of the Game Boy version. For my next game, I wanted to make something similar to classic turn-based artillery games like `Gorillas <https://en.wikipedia.org/wiki/Gorillas_(video_game)>`_ and `Scorched Earth <https://en.wikipedia.org/wiki/Scorched_Earth_(video_game)>`_. I set my version in space with less gravity. So, the game is set on an exoplanet where terraformers reshape the landscape and each other.

Mahjong Solitaire
-----------------

.. image:: images/junkbox_arcade/mahjong_screenshot.png

And to round things off, there's another classic, Mahjong Solitaire. The game is played using 144 tiles, making it a tight fit on a 320x240-pixel screen. I think this is my favourite of the five new games. I had a lot of fun drawing the 36 unique tiles in a 20x26-pixel format.

.. image:: images/junkbox_arcade/mahjong_tiles.png

The ILI 9341 displays come in a range of sizes. I'm using the 3.2-inch version, which is quite playable with a stylus, but the 2.4-inch display is quite cramped.


If you would like to support 101Things, buy me a coffee: https://ko-fi.com/101things
