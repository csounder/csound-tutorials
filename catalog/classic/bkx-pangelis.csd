<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-pangelis.csd: Pangelis
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          alwayson  1
          alwayson  999
gisine    ftgen     0, 0, 4096, 10, 1

garvbL    init      0
garvbR    init      0

          maxalloc  1, 12
          instr     1999  ; the end
          event_i   "e", 0, 7
          endin

          instr     1     ; Pangelis
iamp      =         .2
icps      =         cpsmidinn(p4)

kbend     linseg    1, 6, .75
kbend     port      kbend, 0.001

; vibratro level CC 12
klev      init      0     ; controller 12, 0 to 0.02
; manual bend amount CC 11
kbend2    init      1     ; controller 11, 1 to 1.3
; modulation index CC 14
kmod      init      1     ; controller 14, 1 to 5
; attack time CC 13
iatk      =         0.01  ; controller 13, 0.01 to 1.1
kvib      oscil     klev, 5, gisine
kjit      jitter    0.002, 6, 3
kenv      expsegr   .1, iatk, 1, 2, 0.0001, 2, 0.0001
a1        foscil    iamp*kenv, icps*kbend*(1+kjit)*(1+kvib)*kbend2, 2, 3, kenv*kmod, gisine
          outs      a1, a1
garvbL    =         garvbL + (a1 * .5)
garvbR    =         garvbR + (a1 * .5)
          endin

          instr     999   ; reverb
; reverb level 18
krev      init      1     ; controller 18, 0 to 1
aL, aR    reverbsc  garvbL, garvbR, .95, 15000
          outs      aL * krev, aR * krev
garvbL    =         0
garvbR    =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 7  ; stops after 7 seconds
t 0 180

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
</CsScore>
</CsoundSynthesizer>
