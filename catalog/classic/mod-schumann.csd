<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-schumann.csd: From the Resonance of the Earth
; Matthew Skala. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; nominal value for lowest Schumann resonance in Hz
gibasefreq init      7.83

galeft    init      0
garight   init      0

; basic waveforms
gisintbl  ftgen     1, 0, 16384, 10, 1

; clipping/compression function for output
gicliptbl ftgen     10, 0, 4097, "tanh", -1, 1, 0

; table to keep track of notes that are playing (and until when)
giplayingtbl ftgen     20, 0, 2048, 2, 0

; p1 p2      p3    p4             p5             p6
; i2 <start> <dur> <min_multiple> <max_multiple> <amplitude>

          instr     2

; look for a note to play
inote     =         -1
icandidates =         0
itrynote  =         ceil(p4)
picknote:

; check against other notes that are currently playing
iothernote =         2
checkother:
ioend     tablei    iothernote, giplayingtbl, 0, 0, 0
          if ioend>p2 then

; if within one unit of us, we can't play this note
          if abs(iothernote-itrynote)<3 igoto nexttry

; set up for Euclid's Algorithm
ix        =         itrynote
iy        =         iothernote
euclid:

iz        =         ix%iy
          if iz==0 igoto euclidfinished

ix        =         iy
iy        =         iz

          igoto euclid
euclidfinished:

; GCD is in iy; if it's not 1, we can't play
          if iy!=1 igoto nexttry

          endif

          loop_le   iothernote, 1, 2000, checkother

; at this point, itrynote is one we're allowed to play
; select one such uniformly at random, incremental version
icandidates =         icandidates+1
          if rnd(icandidates)<=1.0 then
inote     =         itrynote
          endif

nexttry:
          loop_le   itrynote, 1, p5, picknote

; record the selected note, to block out other future ones that conflict
; also print it, and do something visible if we couldn't pick a note
          if inote<0 then
          endif
iend      =         p2+p3
          tableiw   iend, inote, giplayingtbl, 0, 0, 0

; a bit of randomization to cut down on beating
irnda     =         gauss(0.8)
irndb     =         gauss(0.6)
irndc     =         gauss(0.4)
irndd     =         gauss(0.6)
irnde     =         gauss(0.8)
knote     linseg    inote+irnda, p3/4, inote+irndb, p3/4, inote+irndc, p3/4, inote+irndd, p3/4, inote+irnde
iphase    =         rnd(1)

; choose a random direction
iangle    =         gauss(3)
ilefta    =         cos(iangle)+sin(iangle)
irighta   =         cos(iangle)-sin(iangle)

; generate enveloped sine wave
kenv      linseg    0, p3/3, p6, p3/3, p6, p3/3, 0
aosc      poscil3   kenv, knote*gibasefreq, gisintbl, iphase

galeft    =         galeft+aosc*ilefta
garight   =         garight+aosc*irighta

          endin

          instr     1000

; tanh limiter
aleft     table3    galeft*0.04, gicliptbl, 1, 0.5, 0
aright    table3    garight*0.04, gicliptbl, 1, 0.5, 0

galeft    =         0
garight   =         0

          outs      aleft*0.99, aright*0.99

          endin
</CsInstruments>
<CsScore>
; P1 p2      p3    p4             p5             p6
; i2 <start> <dur> <min_multiple> <max_multiple> <amplitude>

; cloud 1
i 2.1 0   30 8 40  1
i 2.1 5   .  < <   .
i 2.1 10  .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+3 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 ^+2 .  < <   .
i 2.1 40  20 5 100 1

; cloud 2
i 2.2 45   15 12 38 1.0
i 2.2 ^+10 5  <  <  <

; cloud 3

; cloud 4

; cloud 10

; cloud 5

; cloud 11

; cloud 11+

; cloud 6

; cloud 12

; cloud 12+

; cloud 12++

; cloud 7

; cloud 8

; cloud 9

i 1000 0 36

e
</CsScore>
</CsoundSynthesizer>
