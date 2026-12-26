<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-additive-synth.csd: Additive Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)
garev     init      0

          instr     1

; channel
kspeed    init      2                               ; Speed, 1 to 10
ksemi1    init      0                               ; Semitones, -12 to 12
ktable    init      4                               ; Partials, 3 to 8
iatt      =         .5                              ; ADSR amplitude: Attack, 0.01 to 3
idec      =         .5                              ; ADSR amplitude: Decay, 0 to 1
isus      =         .8                              ; ADSR amplitude: Sustain, 0 to 1
irel      =         .2                              ; ADSR amplitude: Release, 0.01 to 3
klfoamp   init      0                               ; LFO amplitude, 0 to 20
klforate  init      0                               ; LFO rate, 0 to 20
kcutoff   init      1000                            ; Filter/reverb: Cutoff, 200 to 8000

; midi
imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0                               ; pitch bend
kbasefreq =         cpsmidinn(imidinn+kbend+int(ksemi1)) ; controllo midi

; vibrato
klfo      vibr      klfoamp, klforate, 1

; additive
kpartial  init      3
iamptab   =         2                               ; tabella ampiezze
kpartial  =         int(ktable)                     ; tabella parziali

ktrig     changed   kpartial
          if ktrig = 1 then
          reinit    play
          endif
play:

k1        randomh   1, 7, kspeed                    ; indice della tabella letto in modo casuale
k2        randomh   1, 7, kspeed-.9                 ; simile ad un arpeggio di armonici con rate indipendente
k3        randomh   1, 7, kspeed-.8
k4        randomh   1, 7, kspeed-.7
k5        randomh   1, 7, kspeed-.6
k6        randomh   1, 7, kspeed-.5
k7        randomh   1, 7, kspeed-.4

; tabella delle parziali
kfreqtable1 table     k1, i(kpartial)
kfreqtable2 table     k2, i(kpartial)
kfreqtable3 table     k3, i(kpartial)
kfreqtable4 table     k4, i(kpartial)
kfreqtable5 table     k5, i(kpartial)
kfreqtable6 table     k6, i(kpartial)
kfreqtable7 table     k7, i(kpartial)

; tabella ampiezze
iamptable1 table     1, iamptab
iamptable2 table     2, iamptab
iamptable3 table     3, iamptab
iamptable4 table     4, iamptab
iamptable5 table     5, iamptab
iamptable6 table     6, iamptab
iamptable7 table     7, iamptab

; otto oscillatori
a1        poscil    iamp*2, (kbasefreq+klfo), 1     ; frequenza fondamentale
a2        poscil    iamp*iamptable1, ((kbasefreq+klfo)+klfo)*kfreqtable1, 1
a3        poscil    iamp*iamptable2, (kbasefreq+klfo)*kfreqtable2, 1
a4        poscil    iamp*iamptable3, (kbasefreq+klfo)*kfreqtable3, 1
a5        poscil    iamp*iamptable4, (kbasefreq+klfo)*kfreqtable4, 1
a6        poscil    iamp*iamptable5, (kbasefreq+klfo)*kfreqtable5, 1
a7        poscil    iamp*iamptable6, (kbasefreq+klfo)*kfreqtable6, 1
a8        poscil    iamp*iamptable7, (kbasefreq+klfo)*kfreqtable7, 1

asum      sum       a1, a2, a3, a4, a5, a6, a7, a8  ; somma degli oscillatori

afilt     clfilt    asum/8, kcutoff, 0, 4
aout      clip      afilt, 0, 0dbfs
kenv      mxadsr    iatt, idec, isus, irel

          outs      (aout*kenv)*.67, (aout*kenv)*.67 ; uscita con inviluppo
          vincr     garev, aout*kenv

          endin

          instr     3                               ; reverb
ktrig     init      0                               ; Filter/reverb: On
klevel    init      .7                              ; Filter/reverb: Level, 0 to 1
ksize     init      .8                              ; Filter/reverb: Size, 0.1 to 0.99
          if ktrig = 1 then

al, ar    reverbsc  garev, garev, ksize, 16000, sr, 0
adc1      dcblock2  al
adc2      dcblock2  ar
kpan1     randomi   0, 1, 4
kpan2     randomi   0, 1, 8
aout1, aout2 pan2      adc1, kpan1
aout3, aout4 pan2      adc2, 1-kpan2
asum1     =         (aout1+aout2)*klevel
asum2     =         (aout3+aout4)*klevel
          else
asum1     =         0
asum2     =         0
          endif

          outs      asum1*.67, asum2*.67
          clear     garev
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 2 0 -7 -2 .9 .8 .7 .6 .5 .4 .3 .2  ; ampiezze parziali

f 3 0 -7 -2 1 1.1 1.2 1.3 1.4 1.5 1.6 1.7  ; parziali
f 4 0 -7 -2 1 2 3 4 5 6 7 8
f 5 0 -7 -2 1 1.2 1.4 1.6 1.8 2 2.4 2.6
f 6 0 -7 -2 1 2 4 5 7 8 10 11
f 7 0 -7 -2 1 1.3 1.5 1.7 1.9 2.11 3.13 4.15
f 8 0 -7 -2 1 1 3 5 7 9 11 13

i 3 0 14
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
