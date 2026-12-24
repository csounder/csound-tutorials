<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-mpe-brass.csd: Brass Pad for a Soft Keyboard
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; global effects def
gareverb  init      0
gadelayl  init      0
gadelayr  init      0

; global panning setup
gapanshift1 init      -0.1
gapanshift2 init      0.2
gapanshift3 init      -0.2
gapanshift4 init      0.3
gapanshift5 init      -0.3
gapanshift6 init      0.4
gapanshift7 init      -0.4
gapanshift8 init      0.5

; mpe setup

          instr     1

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift1))*.17, (aflt*(1-gapanshift1))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift1)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift1)     ; delay send r with panning

          endin

          instr     2

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift2))*.17, (aflt*(1-gapanshift2))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift2)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift2)     ; delay send r with panning

          endin

          instr     3

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift3))*.17, (aflt*(1-gapanshift3))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift3)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift3)     ; delay send r with panning

          endin

          instr     4

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift4))*.17, (aflt*(1-gapanshift4))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift4)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift4)     ; delay send r with panning

          endin

          instr     5

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift5))*.17, (aflt*(1-gapanshift5))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift5)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift5)     ; delay send r with panning

          endin

          instr     6

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift6))*.17, (aflt*(1-gapanshift6))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift6)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift6)     ; delay send r with panning

          endin

          instr     7

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift7))*.17, (aflt*(1-gapanshift7))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift7)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift7)     ; delay send r with panning

          endin

          instr     8

kn        rand      128                                ; generate a random panning value

kamp      =         5000                               ; instrumet amp
kaft      init      0
kpitch    =         cpsmidinn(p4)

kampmod   madsr     0.2, 0.2, 0.8, 1

a1        vco2      kamp*kampmod+kaft*50, kpitch       ; simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
kaftmod   port      kaft*kpitch, 0.02                  ; make aftertouch to filter modulation more smoother
aflt      mvclpf3   a1, 500+kpitch/1.5+kaftmod/2, 0.2  ; 3pole filter with aftertouch mod
          outs      (aflt*(1+gapanshift8))*.17, (aflt*(1-gapanshift8))*.17
          vincr     gareverb, aflt                     ; reverb send
          vincr     gadelayl, aflt*(1+gapanshift8)     ; delay send l with panning
          vincr     gadelayr, aflt*(1-gapanshift8)     ; delay send r with panning

          endin

          instr     98
adell     init      0
adelr     init      0
adell     delay     gadelayl+adell*0.3, 0.5
asigl     moogvcf   adell, 1500, .6, 1                 ; color feedback
adelr     delay     gadelayr+adell*0.3, 0.75
asigr     moogvcf   adelr, 1500, .6, 1                 ; color feedback
gadelayr  =         0
gadelayl  =         0
          outs      asigl*.17, asigr*.17

          endin

          instr     99

areverbl, areverbr reverbsc  gareverb, gareverb, 0.85, 10000
          outs      (areverbl/2)*.17, (areverbr/2)*.17

gareverb  =         0
          endin
</CsInstruments>
<CsScore>
i 98 0 14
i 99 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
