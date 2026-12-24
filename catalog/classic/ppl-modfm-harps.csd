<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-modfm-harps.csd: Modified FM Harps
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garec     init      0

; massign 2,1

          instr     1

; table ranges
ibot      =         55
itop      =         7040
itm       =         14

; MIDI input
kvib      =         0
kmod      =         0.5
krat      =         1
kscl      =         1
ifr       =         cpsmidinn(p4)
kfr       =         ifr
ifr       =         cpsmidinn(p4)
iscal     =         ifr/440

; mod index & vibrato control
kndx      tablei    (kfr-ibot)/(itop-ibot), 2, 1
kndx      =         kndx*kmod
kvibw     =         kfr*kvib
kv        oscili    kvibw, 5, 1

; bandlimited saw modFM algorithm
amod      oscili    kndx, kfr+kv, 1
aexp      tablei    (kndx-amod)/itm, 3, 1
acar      oscili    0dbfs*aexp, kfr*krat+kv, 1
aout      integ     acar
ablk      dcblock2  aout*0.333
asig      dcblock2  ablk

; envelope shaper
kenv      expsegr   0.0001, 0.005*iscal, 0.5, 3, 0.001, 0.01, 0.0001
asig      =         asig*kenv*kscl

; output
          outs      asig, asig

; recording patchcord
garec     =         asig + garec

          endin

; test instrument
          instr     30
ibot      =         55
itop      =         7040
itmx      =         14
kfc       line      ibot, p3, itop
kndx      tablei    (kfc-ibot)/(itop - ibot), 2, 1
amod      oscili    kndx, kfc, 1
aexp      tablei    (kndx-amod)/itmx, 3, 1
acar      oscili    0dbfs*aexp, kfc, 1
aout      integ     acar
aout2     dcblock2  aout*0.75
aout3     dcblock2  aout2
          outs      aout3, aout3
          endin

; recording instrument
          instr     100
          fout      "catherine.wav", 2, garec
garec     =         0
          endin
</CsInstruments>
<CsScore>
; cosine wave
f 1 0 65537 19 1 1 90 0

f 2 0 131073 -5 56000 4096 1500 4096 241 8192 40 8192 15 8192 6.4 32768 1 65536 0.17
; exponential
f 3 0 65537 "exp" 0 -14 1

i 100 0 14
; i30 0 6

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
