<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ghost-bell.csd: Ghost Bell
; Scott Daughtrey. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaDelL    init
gaDelR    init

gaRvbL    init
gaRvbR    init

          instr     GhostBell, 2

; iBaseHz = 284.76252 ; adjusted for sr 48000
iBaseHz   =         261.625565  ; middle C
; p6 adjusts padsynth partial_bandwidth

; p1 p2  p3      p4         p5       p6  p7  p8  p9  p10
iPadSyn   ftgenonce 0, 0, 2^18, "padsynth", iBaseHz, p6, 2, 1, 1, 1, 0, .03, .0, .8, 0, .2, 0, .2, 0, .02, 0, .03, 0, .02, 0, .04
; R   R   5   R   3   5  b7   R   9   3  b5   5  #5   6  b7   R

aEnv      =         madsr(.002, .4, .3, 1)
iFreq     =         cpsmidinn(p4)
aSig      =         poscil(p5 * aEnv, iFreq*(sr/2^18/iBaseHz), iPadSyn)
aL, aR    pan2      aSig*.9, 0.5

gaDelL    +=        aL * .35
gaDelR    +=        aR * .35
gaRvbL    +=        aL * .12
gaRvbR    +=        aR * .12
          outs      aL, aR
          endin

          instr     Delay
aDelL     =         multitap(gaDelL, p5, .95, p5*3, .70, p5*5, .43, p5*7, .15)
aDelR     =         multitap(gaDelR, p5*2, .83, p5*4, .57, p5*6, .31, p5*8, .05)
          outs      aDelL*p4, aDelR*p4
          clear     gaDelL, gaDelR
          endin

          instr     Reverb
aL, aR    reverbsc  gaRvbL, gaRvbR, .94, 12000
          outs      aL, aR
          clear     gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i "Delay" 0 36 1 .75
; b+200
; p6 adjusts padsynth partial_bandwidth
;              note amp  bw
i 2 0    .15 60 .7 1
i 2 0.5  .   64 .  3
i 2 0.75 .   60 .  3
i 2 1    .   61 .  3
i 2 1.5  .   65 .  5
; b+16
i 2 16    .15 60 . 1
i 2 16.5  .   64 . 3
i 2 16.75 .   60 . 3
i 2 17    .   61 . 3
i 2 17.5  .   65 . 5
; b+32
i 2 32    .15 60 .  1
i 2 32    .   72 .5 1
i 2 32.5  .   64 .7 3
i 2 32.75 .   60 .  3
i 2 33    .   61 .  3
i 2 33.5  .   65 .  5
; b+40
i 2 40    .15 65 .  1
i 2 40.5  .   61 .  3
i 2 40.75 .   65 .  3
i 2 41    .   64 .  3
i 2 41    .   72 .5 1
i 2 41.5  .   60 .7 5
; b+72
; b+80
; b+88
; b+96
; b+104
; b+112
; b+120
; b+128
; b+152
; b+160
; b+168
; b+176

i "Reverb" 0 36

e
</CsScore>
</CsoundSynthesizer>
