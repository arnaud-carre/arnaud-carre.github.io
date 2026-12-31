---
layout: post
title: How to Squeeze a Ballet into 64KiB
subtitle: Technical details about making 64K-Silhouette, a 64KiB Amiga 500 demo, by Arnaud Carré
cover-img: /assets/img/64k/64k_main.png
thumbnail-img: /assets/img/64k/64k_thumb.png
comments: true
tags: [demo, compression, amiga]
---

## Audience

This post is for all demo lovers. I'll explain a few tricks we used to fit a demo with rotoscoped animation and music into 64KiB and run the whole thing on a plain 7MHz Amiga 500.

## The demo

Before going into the technical details, here is "64K-Silhouette" for those of you who missed it. Everything you see and hear comes from a single 64KiB Amiga executable. Code, animations, music, instruments, fonts, graphics... everything!

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <iframe src="https://www.youtube.com/embed/NKSuWhXBZ68" title="64K-Silhouette by Oxygene" loading="lazy" style="position: absolute; top:0; left:0; width:100%; height:100%; border:0;" allowfullscreen></iframe>
</div>

You can download the [Amiga executable on Pouët](https://www.pouet.net/prod.php?which=105907){:target="_blank" rel="noopener"}.

## Slow start

Ever since some friends introduced me to the Revision party when we worked together on [The Fall](https://www.pouet.net/prod.php?which=75773){:target="_blank" rel="noopener"}, I've tried to enter a demo every year. If you finish in the top 3 in a compo you get a nice transparent trophy. It all started in 2020 when [AmigAtari](https://www.pouet.net/prod.php?which=85276){:target="_blank" rel="noopener"} won one in the Wild compo.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/glass_trophy.jpg' | relative_url }}" alt="AmigAtari's Revision 2020 Wild compo trophy" style="display:block; margin:0 auto; width:auto; height:auto; max-width:100%; max-height:min(320px, 40vh);"></div>

Since then I've developed a completely irrational addiction to Revision glass trophies. And for some even more irrational reason I decided to collect them in *different* compos :)

Since then I've been lucky enough to win a trophy in Oldskool Intro with [4k-memories](https://www.pouet.net/prod.php?which=91345){:target="_blank" rel="noopener"} and another one in Amiga Demo with [Cycle-Op](https://www.pouet.net/prod.php?which=94129){:target="_blank" rel="noopener"}. In 2024 I even tried the Game compo and came home with a trophy for [Glubble](https://www.pouet.net/prod.php?which=96577){:target="_blank" rel="noopener"} :) So for April 2025 I had my eye on the Amiga 64KiB Intro compo. A pretty difficult one as nowadays people expect to see an awful lot of stuff in 64KiB.

Well, I spent a bit too much time chilling and with Revision 2025 fast approaching I still had no idea what to do and hadn't started anything. So I quickly gave up on the Amiga 64KiB. (I did manage to sneak [4k-wavy](https://www.pouet.net/prod.php?which=103968){:target="_blank" rel="noopener"} into the Oldskool Intro compo again at the last minute. You need a lot less stuff to fill 4KiB :) )

I promised myself I'd start much earlier the following year and release an Amiga 64KiB at **Revision 2026**!

## The idea

I've always been more interested in the technical side of demos than in the visuals or the story. Probably something to do with my Atari background and the famous "try to beat dis" :)

But for quite some time I'd wanted to make a more "visual" demo. Of course being an Oxygene demo, there still had to be some technical challenge. Usually I'd like people to wonder "How the hell do they display so many sprites or dots?" This time I wanted them to wonder "How the hell did they fit all this into 64KiB?"

What would look impressive on screen and surprise people in 64KiB? I soon thought of a dancing sequence like the one in the legendary [State of the Art](https://www.pouet.net/prod.php?which=99){:target="_blank" rel="noopener"}.

One thing I knew from day one was that I didn't want to make a straight copy. State of the Art had fast techno music, very short sequences and lots of quick cuts. I wanted to go the other way with slow music, contemporary dance or classical ballet and much longer sequences with more detail. And the icing on the cake, the "wow" factor, would be fitting the whole thing into 64KiB!

One day, after typing all sorts of combinations of "dancing", "silhouette" and "ballet" into YouTube, I came across [this old video](https://youtu.be/Fy-O8TsVHAc){:target="_blank" rel="noopener"}. I was fascinated.

That was it! If I could get the atmosphere, the slow pace and the grace of that video into a 64KiB executable, I'd have the demo I'd had in mind for ages.

Before starting anything I left a comment asking the author if I could use the video as inspiration for a "non-profit project". I got the green light very quickly. Damn, this time I'd actually have to get to work :)

<div style="text-align:center;"><img src="{{ '/assets/img/64k/msg.png' | relative_url }}" alt="msg" style="max-width:100%; height:auto;"></div>

So the main part of the demo would be a dancing silhouette. But even a 64KiB demo has to respect a few traditions. I'd also need some music, an Oxygene logo and probably a font to write some very important stuff like credits, greetings etc.

## Music

Every great demo has great music! I knew **Virgill** could write something great in the spirit of the original video.

Remember my promise to start much earlier this year? Well, it was already January when I suggested the idea to Virgill. (Revision deadline in mid-April.) As usual Virgill kindly said yes straight away! From then on I knew we'd have music that would fit the demo perfectly.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/msg2.png' | relative_url }}" alt="msg2" style="max-width:100%; height:auto;"></div>

As usual Virgill understood exactly what I had in mind and composed a superb soundtrack that fits the mood of the demo perfectly.

Virgill composes with his own softsynth, [AmigaKlang](https://www.pouet.net/prod.php?which=85351){:target="_blank" rel="noopener"}. Thanks to the assembly language exporter by *Dan/Lemon*, we generate most of the instrument samples on the Amiga at the beginning of the demo. Generating all the instruments takes about **17 seconds**.

Now I like a 64KiB intro to start quickly. I didn't fancy watching a progress bar for 17 seconds. So I generate the first sample in one second and start the demo! While the big OXYGENE logo scrolls across the screen, the CPU computes all the other samples.

When do I need the second sample in the MOD? Six seconds into the music. By then the 68000 has already finished generating it. And so on for all the other instruments. So you get to watch the demo while the Amiga is still busy synthesizing the soundtrack! A small detail, but I like it when you double-click on a 64KiB intro and it starts :)

To replay the `.mod` I use my [Light Speed Player](https://github.com/arnaud-carre/LSPlayer){:target="_blank" rel="noopener"} (LSP) in `-micro` mode. The replay code takes less than 200 bytes packed and the score is stored in a format that compresses well.

Here is what the LSP exporter says.

```
MOD File........: 197 KiB
  MOD Samples...: 179712 bytes
  MOD Score.....: 21564 bytes
  Main BPM......: 125 (50Hz)
Warning: -nosampleoptim option used. No micro-sample fix will be applied
LSP File........: 217 KiB
  LSP Samples...: 179712 bytes
  LSP Score.....: 41734 bytes
  Duration......: 02:46
  LSP Frames....: 8271
NOTE: -micro option enabled, please use LightSpeedPlayer_Micro.asm replayer!
```

A few samples (mainly drums) are stored directly in the executable. Here's what we actually pay for the music once packed.

| | Compressed bytes |
|:---|---:|
| Samples we don't synthesize | 5,165 |
| Instrument generation code and data | 1,334 |
| Score (LSP micro) | 1,476 |
| **Total** | **7,975** |

So Virgill's superb **197KiB** MOD file takes less than **8KiB** in the final executable!

**Note:** Virgill did a great write up about composing his music in this [great video!](https://youtu.be/r_6qkxWHdbE){:target="_blank" rel="noopener"}

## Rotoscoping

How do you get a realistic animation of a dancer on an oldskool computer? Well, how did they do it in Karateka, Prince of Persia, Another World etc.? Rotoscoping!

The idea was to write a little tool to display the frames of the YouTube video and let me trace the outline of the dancer frame by frame. I'd already written a very similar tool to encode silhouettes for my [4k-memories](https://www.pouet.net/prod.php?which=91345){:target="_blank" rel="noopener"} demo.

When you start designing a demo you have to decide how long each part will last, at what frame rate, how many parts you'll have etc. It's always funny to compare these figures with the ones you end up with on release day :)

| | Original idea | Released demo |
|:---|---:|---:|
| Time per animation frame | 3 VBLs | 2 VBLs |
| Frame rate | 16.67Hz | 25Hz |
| Animation frames | 2,000 | 1,003 |
| Dancing time | 2 min | 40.12 sec |
| Total demo time | 3 min | 2 min 52 sec |

At 3 VBLs per frame I could get quite a lot of animation for my bytes. Two minutes of dancing would leave me one minute to squeeze in a few effects, the logo, credits and greetings.

Mon/Oxygene insisted I try running the animation in 2 VBLs. And he was sooooo right! Of course you lose quite a bit of playing time for the same number of frames. But it was one of the biggest improvements we made to the visuals. The movement is much smoother and you hardly notice the polygon edges or the vertices jittering from one frame to the next.

## What went wrong

I modified my old 4k-memories tool so I could step through a video and draw polygons with the mouse. In my mind the silhouette wouldn't change much from one frame to the next. To create frame N+1 the tool would simply copy frame N and I'd hold down Shift and move a few points around with the mouse.

Here I'm doing just *one arm*, then moving the points by hand on the next frame.

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/manual_rotoscop.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>

Well, just have an arm pass in front of the body and suddenly you have a completely different polygon! So I added a few functions to insert and delete intermediate points.

I started rotoscoping a few frames by hand. At that point I thought I'd need 2,000 frames. I timed myself rotoscoping 10 frames and quickly realized this wasn't going to work. It was taking too long. It would take me 6 months of full-time work to rotoscope 2,000 frames!

## Automatic rotoscoping

In January 2026 it occurred to me that somebody might have solved this problem since the 80s :)

So I googled something like "I'm looking for a C library I can integrate into my rotoscoping tool to automatically trace the outline of a black and white image". I have to admit the AI in Google Search is pretty cool for that :) The short answer was "OpenCV".

Believe it or not, I'd never heard of this library. I've since discovered it's quite well known :)

Anyway I had it running in my tool in no time. (That's one thing I love about C libraries, I find them so much easier to integrate than C++ ones.) And then... magic! I press a key and bingo, I get the wireframe outline of my monochrome bitmap!

I added a few parameters to fine-tune the contour detection. Thanks to Dear ImGui I could also see immediately what the quantization was doing to the silhouette.

Here is the same job with OpenCV, once I'd tweaked the parameters.

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/opencv_rotoscop.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>

## Cleaning up the frames by hand

Unfortunately the original video has lots of effects superimposed on the dancer. For my nice automatic contour detection to work I need a single, clearly visible silhouette without any extra pixels floating around. Cleaning up all these frames is a very tedious job. *Mon* did a huge amount of work by hand on the sequences I wanted to use.

To give you an idea, here are two frames before and after Mon got his hands on them.

<div style="display:flex; justify-content:center; align-items:center; gap:2%; margin-bottom:1em;"><img src="{{ '/assets/img/64k/frame_0581_raw.png' | relative_url }}" alt="frame 0581 raw" style="max-width:49%; height:auto;"><img src="{{ '/assets/img/64k/frame_0581_clean.png' | relative_url }}" alt="frame 0581 clean" style="max-width:49%; height:auto;"></div>
<div style="display:flex; justify-content:center; align-items:center; gap:2%; margin-bottom:1em;"><img src="{{ '/assets/img/64k/frame_1959_raw.png' | relative_url }}" alt="frame 1959 raw" style="max-width:49%; height:auto;"><img src="{{ '/assets/img/64k/frame_1959_clean.png' | relative_url }}" alt="frame 1959 clean" style="max-width:49%; height:auto;"></div>

## Wireframe shapes

So one frame of our dancer is basically a wireframe outline, i.e. a list of N vertices. Join each vertex to the next one with a line, then join the last one back to the first and you get what I call a "shape" in my tool.

Now what happens when the dancer bends an arm or a leg and you get a hole in the silhouette? Here I've circled two extra shapes in yellow.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/mult_shapes.png' | relative_url }}" alt="mult shapes" style="max-width:100%; height:auto;"></div>

So a frame can contain one or more shapes.

I draw all the edges with the Amiga blitter in line mode, using the option to plot only one dot per scanline for each line. Once all the shapes are drawn I do a single fullscreen blit using the famous Amiga blitter FILL we all used to fill 2D polygons.

The beauty of the XOR fill is that I don't even need to know which shape is a hole. Just draw all the shapes in the frame and fill the screen in one go!

## Shape encoding

The demo runs in 320x180. Usually you'd do an Amiga demo in 320x256 but Revision has a 16:9 option for showing your demo on the big screen. You lose a bit of resolution but believe me, seeing your demo fill the whole width of that huge screen is quite impressive!

My first idea was to use one byte for X and one for Y, with a little scaling table for X (0 stays 0 and 255 becomes 319). But you lose a bit of precision as you only have 256 possible values for 320 different X positions.

To keep full precision I went for delta encoding instead. Store the first vertex as is (X,Y), then for each subsequent vertex store the difference from the previous one (X2-X1, Y2-Y1). I pick a vertex somewhere near the top left of the shape as my starting point so its coordinates fit in two bytes.

If a delta doesn't fit in a signed byte (−128 to +127), the exporter simply inserts an extra vertex along the edge. As you can see in the log this happened only 6 times (12 bytes) in 1,003 frames.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/rotowire_export.png' | relative_url }}" alt="rotowire export" style="max-width:100%; height:auto;"></div>

**Note:** The 119300 bytes in the log are the size of the expanded stream at runtime. When the demo starts I decode the delta byte stream into nice 16-bit absolute coordinates to please my rendering code :)

Here's how I encode one animation frame.

```
byte: shape_count
repeat shape_count times
{
    byte: vertex_count
    byte: absolute X of first vertex
    byte: absolute Y of first vertex

    repeat (vertex_count - 1) times
    {
        byte: delta X
        byte: delta Y
    }
}
```

The tool exports two files from two different videos. One for the ballet dancer's jump and one for the contemporary dance sequences. Together the two unpacked delta streams take **66,927 bytes** (65.35KiB).

I'd decided to use DEFLATE (Zip) to pack the demo instead of Shrinkler (more on that later).

With Zip the animation packs down to **48,126 bytes** (47KiB).

<div style="text-align:center;"><img src="{{ '/assets/img/64k/data_export.png' | relative_url }}" alt="data export" style="max-width:100%; height:auto;"></div>

## Entropy and compression

Many lossless compression algorithms look for repeated strings of bytes in your data. For example, "I've already seen the next 5 bytes 2347 bytes ago". Each packer has its own little recipe for encoding the 5 and the 2347. DEFLATE uses Huffman coding, ZX0 uses Elias codes, Shrinkler uses arithmetic coding etc. But they are **all** looking for similar strings of bytes.

So the more alike consecutive bytes are, the better your chances of finding repeated strings and getting a better compression ratio.

Most of my shape data consists of delta bytes (dX,dY). But every now and then there's an absolute (X,Y) for the first vertex of a shape. Why not store that one as a delta too, relative to the first vertex in the previous frame? Chances are I'll get a much smaller range of values.

Now look at a long list of vertices in my byte stream.

```
dX0 dY0 dX1 dY1 dX2 dY2 ... dXn dYn
```

Suppose I have two edges with exactly the same sequence of X deltas. It only takes one different Y delta in the middle to spoil the match. Let's give the packer this instead.

```
dX0 dX1 dX2 ... dXn
dY0 dY1 dY2 ... dYn
```

Same idea again, put bytes of the same kind together.

And every now and then I still have a "shape count" or a "vertex count" byte polluting my nice stream of dX's. Why not put those in their own streams too? Just look at a small part of the "number of shapes per frame" stream.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/shape_count_stream.png' | relative_url }}" alt="shape count stream" style="max-width:100%; height:auto;"></div>

Most frames have only one shape. Imagine how happy your packer is going to be when it sees this :)

In the end my exporter reshuffles the data into 7 separate byte streams.

| Stream | Contents |
|---:|:---|
| 1 | Number of shapes in the frame |
| 2 | Number of vertices in the shape |
| 3 | X delta of the first vertex relative to the previous frame |
| 4 | Y delta of the first vertex relative to the previous frame |
| 5 | X deltas of the remaining vertices |
| 6 | Y deltas of the remaining vertices |
| 7 | Events (gusts of wind for the particles) |

And here comes the magic of entropy! The unpacked files are exactly the same size (66,927 bytes) but now pack down to **46,662 bytes** using the *exact same packer*. Saving 1.5KiB may sound like peanuts but believe me, when you're doing a 64KiB intro it's a lot!

<div style="text-align:center;"><img src="{{ '/assets/img/64k/data_export_i.png' | relative_url }}" alt="data export i" style="max-width:100%; height:auto;"></div>

## Vector is your friend

I knew the dancer would eat up most of my 64KiB so I'd have very few bytes left for all the other graphics. I'd had vector fonts in mind from the beginning but I imagined the format would be horribly complicated for a 64KiB intro and a poor little 7MHz CPU.

Then I had a look at the SVG format and discovered you can do pretty much everything I needed with just 5 commands and a few Bézier curves! I also came across this superb online [SVG path editor by Yann Armelin](https://github.com/Yqnn/svg-path-editor){:target="_blank" rel="noopener"}.

You can put a bitmap in the background and very easily draw Bézier curves over it. For my first test I found a silhouette of a dancer and traced it by hand in the editor. It didn't take me long to get this little lady down to a few commands and some integers.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/svg_editor.png' | relative_url }}" alt="svg editor" style="max-width:100%; height:auto;"></div>

I've circled the available commands in yellow. M for "move to", L for "line to", C for a cubic Bézier curve, Q for a quadratic Bézier curve etc. It turns out sampling a Bézier curve on a 68000 is very simple and takes very little code. My entire "SVG" renderer is **310 lines of 68000 assembly**!

Here's my [SVG path decoder]({{ '/assets/img/64k/bezier.asm' | relative_url }}){:target="_blank" rel="noopener"}.

Now I wasn't too keen on drawing a whole font by hand in the SVG path editor. Luckily I found [Google Font to SVG Path](https://danmarshall.github.io/google-font-to-svg-path/){:target="_blank" rel="noopener"}. Pick a font, type some text and out comes the SVG path with all the right commands!

**Note:** Some people didn't like my choice of font. I deliberately picked one with lots of curves just to show off my SVG path renderer. With a more modern, rectangular font you might have thought I'd simply stored the characters as bitmaps. Maybe the old Atari coder in me should have resisted the temptation to show off this time :)

I wrote a function in my C++ exporter that takes an SVG path and splits the commands and numbers into several byte streams. You know why by now :)

<div style="text-align:center;"><img src="{{ '/assets/img/64k/svg_export.png' | relative_url }}" alt="svg export" style="max-width:100%; height:auto;"></div>

In the end practically all the graphics in the demo are SVG paths.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/glyphs.png' | relative_url }}" alt="glyphs" style="max-width:100%; height:auto;"></div>

## Main logo

For the opening I wanted a huge OXYGENE logo scrolling slowly across the screen, a bit like those impressive megascrollers from the good old Atari days. We tried several versions of the logo, with and without shading. In the end what worked best was a simple one-bitplane font, some rasters behind it and above all the 3 stylized silhouettes in front.

All 3 silhouettes use the very same SVG path at different scales. (Thank you vector graphics!)

I like the idea that while you're watching this very long, very slow scroll getting you in the mood for a nice peaceful demo, the poor 68000 is busy synthesizing instruments like a maniac :)

One little detail about this scroller. The logo is more than 1024 pixels wide and the Amiga blitter can only fill 1024 pixels in one pass. To do it in two passes I'd also have to clip the outlines of the letters at X=1024.

Being lazy (I hate writing clipping code), I wrote a CPU line drawing routine for a *vertical* fill. Once I've drawn all the outlines I just XOR each scanline with the one above it. No clipping :)

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/oxygene_logo.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>

## Drawing the dancer by hand

This was the first part I coded for the demo, mostly to test my SVG path code. At first I drew the whole silhouette on screen in one go. A bit boring. Then I thought I'd draw the line slowly on a much bigger screen and have the camera follow the tip of the line. Still a bit "mehh". But once I added a bit of elastic lag to the camera the effect looked really nice.

I showed a preview to Virgill and he said "It's great, but you should try adding a hand and a pencil". I was a bit sceptical but gave it a try with a one-bitplane hand and pencil. And boy was Virgill right! It's amazing how much that little pencil added to the effect!

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/hand_draw.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>


## Particles

I had several wireframe pictures in the demo. The dancer I'd just drawn by hand, the ballet dancer's first jump and the very last picture. I was scratching my head trying to find a nice way to make all these pictures appear and disappear.

I started with a classic colour fade-in and fade-out. Quite boring. Then it occurred to me that very few pixels are actually lit in a wireframe picture. Why not take all these pixels and make them fly off the screen? A bit like the dots flying off the 3D cube in [Hardwired](https://youtu.be/CNUCOvjxd3o?t=245){:target="_blank" rel="noopener"}, an effect that blew me away as a teenager!

64K-Silhouette uses several different particle routines for the effects described below.

### Particle fade-out

I use this effect to fade out a wireframe picture, for example when the pixels forming the outline of the first hand-drawn dancer blow away in the wind.

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/particles_fadeout.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>

First I scan the whole screen pixel by pixel (well, 32 by 32 :) ) and build a list of (X,Y) positions, one per lit pixel. This can take 2 to 4 VBLs but nothing is moving on screen at that point so it's no big deal.

Once the list is complete, I spawn a fixed number of particles every frame, with a limit on the number of particles in flight at any one time. Each flying particle has a position and a velocity. They all get the same acceleration vector, which I rotate a little bit at random each frame to simulate the wind. A simple Euler integration, requiring just a few ADD instructions, does the job of simulating particle motion in a force field.

```
movem.l	(a0)+,d0-d3
add.l	d5,d2			; spdx += acc x
add.l	d6,d3			; spdy += acc y
add.l	d2,d0			; x += spd x
add.l	d3,d1			; y += spd y
movem.l	d0-d3,-16(a0)
```

I use 16.16 fixed point throughout. One particle takes 16 bytes (X, Y, speed X, speed Y). The current acceleration vector (call it wind, gravity or whatever you like) is the same for all particles so I keep it in d5 and d6.

As soon as a particle flies off the screen I can start another one, until my list of positions is empty.

### Particle fade-in

Now suppose I want the pixels to fly *onto* the screen and draw something, like the first wireframe ballet dancer.

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/particles_fadein.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>

This time I draw the picture off screen and scan it as before. So now I have a list of *destination* positions.

Every frame I spawn a fixed number of particles along the top of the screen. As soon as a particle is born I pick its destination from the list. No need to bother with gravity this time. I know where the particle starts, where it has to land and how long it has to get there (64 frames). It travels in a straight line so I only have to compute its velocity once, when I spawn it.

Here's what's left in the inner loop.

```
move.l	(a0)+,d0	; x
move.l	(a0)+,d1	; y
add.l	(a0)+,d0	; x += linear speed x
add.l	(a0)+,d1	; y += linear speed y
movem.l	d0-d1,-16(a0)
```

## Rendering the dance

By then the demo was almost finished. In my head :)

I had the hand drawing part, I'd use my SVG font for the credits and greetings and for the dance I just had to play the animation frame by frame, draw the wireframe shapes and fill them.

A single colour silhouette looked a bit boring so I added a classic "motion blur" effect using the bitplanes. It looked nice but I still had a small dancer in the middle of a mostly empty screen. Then I remembered I'd written all this fairly generic particle code just to fade a few pictures in and out. Why not use it to fill up some of that empty space?

I started by dropping particles from the top of the screen with a constant gravity vector. Quite boring. Then I tried spawning them along the outline of the dancer herself. Now that outline is moving all the time and what a difference it makes! I was pretty happy with the result.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/dance_render1.png' | relative_url }}" alt="Particles streaming from the outline of the dancer" style="max-width:100%; height:auto;"></div>

Watching the effect over and over again I noticed how quickly the dancer sometimes changes direction, turning from left to right and back again. I already had the physics code. Why keep the acceleration vector pointing down all the time?

So I added a little "event" system to my rotoscoping tool. I can pick a frame and set the strength and direction of a gust of wind. All the particles react automatically! (The acceleration vectors for these events are encoded in byte stream #7.) Watch what happens when the dancer makes those sudden moves to the left and right.

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/particles_physics.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>

**Note:** The dancer moves at **25Hz** but I wanted the particles to feel fast and smooth so I animate them at **50Hz**. That means I have to draw and clear the particles twice while the very same frame of the dancer is on screen. Luckily the Amiga video hardware lets me swap just the one bitplane I use for the particles to avoid tearing. (On the Atari, I wouldn't have been able to swap just the particle bitplane because all 4 bitplanes are interleaved. I'd have had to use a completely different technique!)

## Two dancers

As the music gets louder towards the end I wanted a big finish. How about having *two* dancers on screen? I use the same animation data twice but play one copy backwards so you don't see the two girls doing exactly the same thing.

At first I gave each dancer a 2-colour motion blur. Quite boring. In the final version I kept a 3-colour motion blur for one dancer and used raster colours for the other one.

With two dancers to draw and fill I didn't have enough CPU time left to display a decent number of particles. So out went the particles and in came a few subliminal pictures flashing up every now and then in sync with the music. Being an old Atari coder I couldn't resist sneaking in an Atari logo :)

I think the two dancers work pretty well together even without the particles.

<div style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden;">
  <video controls preload="metadata" style="position: absolute; top:0; left:0; width:100%; height:100%;">
    <source src="{{ '/assets/img/64k/dance_render2.mp4' | relative_url }}" type="video/mp4">
  </video>
</div>

## Keeping in sync on faster Amigas

The demo is made for the basic Amiga 500 (the real one :) ). But it's nice to have the demo run the same way on faster Amigas too, like the A1200, the A4000 and even funky 68060-accelerated Amigas.

Also, many parts are synced to the music (for example, the particle fade-out of the first hand-drawn silhouette is synced to the sound of the wind in the music). All this timing is hardcoded with a few "wait x VBLs" instructions here and there. Once it works, you don't touch the timings anymore and you're good on any Amiga 500.

But when you run the demo on an A1200, the CPU is faster so all the CPU-intensive stuff, like pre-rendering the greetings logos and scanning the screen to build the particle position lists, runs way faster. So all your hardcoded timings to keep everything in sync with the music are fucked up.

To make it run the same way on all Amigas, I decided to use a very dumb solution, quick and easy to implement. All the other Amigas would run the demo faster than the A500. So in the end all you have to do is "wait" a certain number of VBLs at each "sync point" in the demo.

I did a quick check and found only 10 points in the demo where I needed to sync up with the music. I created a macro called `M_SYNC_POINT` and put it at each of these 10 points in the code. Here's what the macro looks like.

```
	macro	M_SYNC_POINT
		IF	SYNC_ENGINE_RECORDING
			move.w	m_clock(a6),d7
			move.w	d7,$100.w
		ELSE
			move.l	m_pSyncData(a6),a4
			move.w	(a4)+,d7
			move.l	a4,m_pSyncData(a6)
.wSync\@:	cmp.w	m_clock(a6),d7
			bgt.s	.wSync\@
			ENDC
		endm
```

How does it work? Once I'm happy with the music sync on the A500, I run the demo once in the WinUAE emulator with `SYNC_ENGINE_RECORDING` set to 1. (WinUAE's A500 timing is almost perfect, it's quite impressive!)

In WinUAE I set a breakpoint on every CPU write to `$100`. At each sync point the emulator stops and brings up the debugger. As you can see in the macro, d7 contains the current VBL count, which I write down on a sheet of paper :) (Yeah, I still consider a sheet of paper a modern tool.) I do this for all 10 sync points.

Now for the magic! In the final release, `SYNC_ENGINE_RECORDING` is set to 0. At each sync point the code fetches one of these recorded values. If the VBL counter hasn't reached it yet, the code just waits. (That means you're probably on a faster Amiga and you have to wait until the VBL counter reaches exactly the same value as on the A500.)

Simple, almost primitive, but it just works :)

As a totally useless bonus, here are the few values that make 64K-Silhouette run the same way on everything from an A500 to a 68060-equipped Amiga :)

```
; timing for some sync points, recorded on A500 ( SYNC_ENGINE_RECORDING )
syncData:		dc.w	$19,$557,$93b,$b18,$d11,$f68,$1474,$16cd,$1deb,$1e19
```

## Executable and compression

During development I could assemble and pack the different parts of the demo separately to keep an eye on where all my precious bytes were going. Here's my Google Sheets chart for the final version, with the dancer animation left out.

<div style="text-align:center;"><img src="{{ '/assets/img/64k/packing_chart.png' | relative_url }}" alt="packing chart" style="max-width:100%; height:auto;"></div>

| Tag | Packed size in bytes | What's in there |
|:---|---:|:---|
| background | 156 | Small silhouettes during the OXYGENE logo scroll |
| code | 3,605 | All the demo code except the softsynth |
| dancer.svg | 367 | SVG path for the dancer drawn by hand |
| exemusic | 1,334 | Softsynth code and data for generating the instruments |
| glyphs | 2,111 | SVG paths for all the characters and a few symbols (Commodore, Revision and Atari logos) |
| hand | 515 | Bitmap of the hand and pencil |
| isamp | 5,165 | Raw samples I don't synthesize |
| lsmusic | 1,476 | LSP music score |
| rasters | 257 | Colours for all the background rasters |

## L-Packer

The 64K-Silhouette executable is packed with my own executable packer, [L-Packer](https://github.com/arnaud-carre/L-Packer){:target="_blank" rel="noopener"}. Why do that when there are tons of Amiga executable packers already? First and most importantly, because it's fun :) At least to me. I've loved packers ever since I was a teenager and had no idea what was going on when I saw the background colours flashing like crazy in oldskool demos.

But more importantly, there was something missing on the Amiga and Atari. A packer with a decent packing ratio **and** a decent depacking speed. I could have used the insanely good [Shrinkler](https://github.com/askeksa/Shrinkler){:target="_blank" rel="noopener"} by Blueberry. My executable might have been 5% smaller. But it would have taken about 31 seconds to depack 64KiB.

I don't like waiting 30 seconds to run a 64KiB Amiga demo and then waiting another 30 seconds for the music softsynth to finish :)

So I created L-Packer, which can try up to 3 different packing algorithms (DEFLATE, ZX0 and LZ4) and select the best one for your exe. L-Packer can also compress Atari executables and uses multithreading to test different packing algorithms quickly. If you're making a 64KiB-ish demo on Amiga or Atari, you should give it a try :)

In the end, 64K-Silhouette takes only 4 seconds to depack.

Here's the final packing log for 64K-Silhouette.

```
L-Packer v0.96(beta) by Leonard/Oxygene
Atari & Amiga executable cruncher

AMIGA Executable detected
Original size.....: 146KiB (148588 bytes)
Merging 4 hunk(s) into 2
           Mem      Disk    Alloc  Reloc
Hunk #00:  ANY    140232   426868   32 ( 15 + 17 )
Hunk #01:  CHIP     8104   423420
Testing 3 packing algorithm(s) on 148399 bytes...
Processing 6 jobs using 6 worker threads...
6 jobs succeed in 1.82 sec
    LZ4 packs to 87476 bytes (including 210 header bytes) in 0.01sec
    ZX0 packs to 72595 bytes (including 216 header bytes) in 1.94sec
DEFLATE packs to 64364 bytes (including 1048 header bytes) in 1.06sec
Best packing algorithm: DEFLATE
Writing "64kDance.exe"
L-Packer size: 63KiB (64444 bytes)
```

**Note:** This is the final version with some ADPCM-compressed samples. The final exe is 63KiB. The party version was way closer to the 64KiB limit :) Also, notice the filename `64kDance.exe`. I'm still using the original codename :)

## Conclusion

Fortunately, 64K-Silhouette took first place in the "Amiga 64KiB" category at Revision 2026! So I won another glass trophy! (I still haven't received it, but I hear it should arrive soon :) )

One thing I love about making demos is that you never really know what you're going to end up with.

If I hadn't wanted to test my SVG path renderer, there probably wouldn't be a hand drawing part. If the screen hadn't looked so empty around the dancer, there wouldn't be any particles. And without particles, I would never have thought about adding gusts of wind synced to the dancer's movements.

Designing a demo is a very organic, sometimes chaotic process. You start with a vague idea, write some code, watch the result, get some new ideas, write some more code, etc.

And to me, that's probably the most enjoyable part of making demos :)

You can download the [Amiga executable on Pouët](https://www.pouet.net/prod.php?which=105907){:target="_blank" rel="noopener"}.

Enjoy!

Leonard / Oxygene
