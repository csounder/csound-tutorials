<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-duyshape.csd: Three Waveshapers in Three Bands
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1         ; DUY 'Shape' ProTools plugin emulator

ilevl     =         p4*32767  ; Output level
icut1     =         p5        ; Low/Mid crossover freq
icut2     =         p6        ; Mid/High crossover freq
itabl1    =         p7        ; Low waveshape table
itabl2    =         p8        ; Mid waveshape table
itabl3    =         p9        ; High waveshape table

ain       soundin   "marimba.aif"
ain       =         ain*32768
ain       =         ain/65536

alo       tone      ain, icut1
atm       tone      ain, icut2
amd       atone     atm, icut1
ahi       atone     ain, icut2

alo       tablei    alo, itabl1, 1, .5
amd       tablei    amd, itabl2, 1, .5
ahi       tablei    ahi, itabl3, 1, .5

amix      =         alo + amd + ahi

amix      dcblock   amix

          outall    (amix*ilevl)/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 1025 7 -1 1024 1  ; No effect
f 2 0 1025 7 1 1024 -1  ; Inverter
f 3 0 1025 7 0 512 0 512 1  ; Pos 1/2 wave rectifier
f 4 0 1025 7 -1 512 0 512 0  ; Neg 1/2 wave rectifier
f 5 0 1025 7 1 512 0 512 1  ; Full wave rectifier
f 6 0 1025 -7 1 1024 1  ; + DC offset
f 7 0 1025 -7 -1 1024 -1  ; DC offset
f 8 0 1025 -7 -1 512 0 256 .5 256 .5  ; Unipolar clipping distortion
f 9 0 1025 7 0 512 1 0 -1 512 0  ; 2's complement distortion
f 10 0 1025 17 0 0 205 1 410 2 615 3 820 4  ; 5 Step staircase
f 11 0 1025 17 0 0 128 1 256 2 384 3 512 4 640 5 768 6 896 7  ; 8 Step staircase
f 12 0 1025 8 -1 12 -.99 1000 .99 12 1  ; Gentle distortion
f 13 0 1025 8 -1 256 -.55 256 0 256 .45 256 1  ; Valve distortion
f 14 0 1025 13 1 1 0 2 2 1  ; Nice Distortion
f 15 0 1025 13 1 1 0 10 .1  ; Slight 2nd harmonic
f 16 0 1025 7 -1 384 0 256 0 384 1  ; Crossover distortion
f 17 0 1025 -7 -.5 256 -.5 512 .5 256 .5  ; Hard clipping distortion
f 18 0 1025 7 -1 500 0 6 -1 12 1 6 0 500 1  ; Zero crossing spike
f 19 0 1025 7 -1 512 0 100 .2 2 0 410 1  ; Linear discontinuous
f 20 0 1025 7 -1 128 -.75 0 0 256 0 0 -.25 256 .25 0 0 256 0 0 .75 128 1  ; Holes
f 21 0 1025 7 0 64 1 128 -1 128 1 128 -1 128 1 128 -1 128 1 128 -1 64 0  ; 4 Triangles
f 22 0 1025 9 .5 1 270  ; Sine curve
f 23 0 1025 5 .001 1024 1  ; Exponential curve (unipolar)
f 24 0 1025 8 -1 256 -.8 256 0 256 .8 256 1  ; Rough compress
f 25 0 1025 13 1 1 0 1 1  ; 2nd harmonic
f 26 0 1025 13 1 1 0 1 1 1  ; 2nd & 3rd harmonics
f 27 0 1025 13 1 1 0 1 0 1  ; 3rd harmonic
f 28 0 1025 13 1 1 0 1 0 0 1  ; 4th harmonic
f 29 0 1025 13 1 1 0 1 0 0 0 1  ; 5th harmonic
f 30 0 1025 13 1 1 0 1 0 0 0 0 1  ; 6th harmonic
f 31 0 1025 13 1 1 0 1 0 0 0 0 0 1  ; 7th harmonic
f 32 0 1025 13 1 1 0 1 0 0 0 0 0 0 1  ; 8th harmonic
f 33 0 1025 13 1 1 0 1 0 0 0 0 0 0 0 1  ; 9th harmonic
f 34 0 1025 13 1 1 0 0 1 0 1 0 1 0 1 0 1 0 1 0 1  ; Even harmonics
f 35 0 1025 13 1 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1  ; Odd harmonics
f 36 0 1025 13 1 1 0 1 0 0 0 0 0 0 0 0 0 1 1 1 1 1 1  ; High harmonics
f 37 0 1025 13 1 1 0 1 0 1 0 0 1 0 0 0 1 0 1  ; Random harmonics
f 38 0 1025 10 0 1  ; 2 sines
f 39 0 1025 10 0 0 1  ; 3 sines
f 40 0 1025 10 0 0 0 1  ; 4 sines
f 41 0 1025 10 0 0 0 0 1  ; 5 sines
f 42 0 1025 10 0 0 0 0 0 1  ; 6 sines
f 43 0 1025 10 0 0 0 0 0 0 1  ; 7 sines
f 44 0 1025 10 0 0 0 0 0 0 0 1  ; 8 sines
f 45 0 1025 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1  ; 16 sines
f 46 0 1025 7 -1 512 -1 0 1 512 1  ; 1-Bit D/A
f 47 0 1025 21 2  ; Linear Noise
f 48 0 1025 21 1  ; White Noise

;   Strt Leng Levl LoFrq HiFrq Tabl1 Tabl2 Tabl3
i 1 0.00 1.47 1.00 250   5000  26    02    05
e
</CsScore>
</CsoundSynthesizer>
