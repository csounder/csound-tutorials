<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-webcompress.csd: Compressor for Each Band
; Erez Webman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Written by Erez Webman (C).

; GLOBAL READER FROM INPUT WAV FILE
          instr     2
asnd      soundin   "speech1.aiff"
asnd      =         asnd*32768
gasig     =         asnd
          endin

          instr     1
; INITIALIZATION
ihedroom  =         96
ifreq     =         p4
ithresh   =         p5
iratio    =         1/p6
ireamp    =         exp(p7*0.11512925)
iq        =         2.85
icfreq    =         p8
idisp     =         p9
; INPUT FILE + FILTERING
ain       =         gasig
ain       butterbp  ain, ifreq, ifreq/iq
ain       butterbp  ain, ifreq, ifreq/iq
ain       butterbp  ain, ifreq, ifreq/iq
ain       butterbp  ain, ifreq, ifreq/iq
; ENVELOPE FOLLOWER
kenv      rms       ain, icfreq
kenv      =         8.68588964*log(kenv/0dbfs*32768+0.0001)-ihedroom
; CALCULATE AMPLITUDE REDUCTION (IN dB)
kreduce   =         (kenv >= ithresh ? (kenv-ithresh)*(iratio-1) : 0)
areduce   interp    kreduce
areduce   butterlp  areduce, icfreq
; PERFORM THE ACTUAL COMPRESSION
aout      =         ain*exp(areduce*0.11512925)*ireamp
          outall    aout/8402
          endin
</CsInstruments>
<CsScore>
i 2 0 8  ; global sound reader

; t freqthresh--ratio--reamp-cfreq-disp
i 1 0 8 32    0   1   0  20 0
i 1 0 . 40    .   .   .  .  .
i 1 0 . 50    .   .   .  .  .
i 1 0 . 63    .   .   .  .  .
i 1 0 . 80    .   .   .  .  .
i 1 0 . 101   .   .   .  .  .
i 1 0 . 127   .   .   .  .  .
i 1 0 . 160   .   .   .  .  .
i 1 0 . 201   .   .   .  .  .
i 1 0 . 253   .   .   .  .  .
i 1 0 . 320   .   .   .  .  .
i 1 0 . 403   .   .   .  .  .
i 1 0 . 508   -30 2.5 9  40 .
i 1 0 . 640   .   2.7 11 .  .
i 1 0 . 806   .   2.9 13 .  .
i 1 0 . 1016  -35 3.1 15 .  .
i 1 0 . 1280  .   3.4 .  .  .
i 1 0 . 1613  .   .   .  .  .
i 1 0 . 2032  -40 .   .  .  .
i 1 0 . 2560  .   3.2 .  .  .
i 1 0 . 3225  -45 3   12 .  .
i 1 0 . 4064  .   2   .  .  .
i 1 0 . 5120  .   1   .  20 .
i 1 0 . 6451  .   .   .  .  .
i 1 0 . 8127  .   .   .  .  .
i 1 0 . 10240 .   .   .  .  .
i 1 0 . 12902 .   .   .  .  .
i 1 0 . 16255 .   .   .  .  .
i 1 0 . 20480 .   .   .  .  .

f 0 1
f 0 2
f 0 3
f 0 4
f 0 5
f 0 6
f 0 7
f 0 8
e
</CsScore>
</CsoundSynthesizer>
