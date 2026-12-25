<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-wobbling-strings.csd: Strings with Tremolo
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gi_altfm  ftgen     0, 0, 17, 2, 0, .2, .3, 0.8, 1.0, 0.8, 0.5, 0.2, 0, -0.3, -0.5, -0.8, -1.0, -0.9, -0.7, -0.3, 0 ; casio

gitremtab ftgen     0, 0, 513, 8, 1, 1, 0, 510, 0, 1, 0.7

          opcode    wobstrings, a, kkjj
kamp, kfqc, itremrate, intens0 xin
intens    =         intens0
idur      =         abs(p3)
itie      tival
ireverse  =         0
intens    *=        10
kndx1     =         7.5/log(kfqc)
kndx2     =         15/sqrt(kfqc)
kndx3     =         1.25/sqrt(kfqc)

ktrans    =         oscili(intens, itremrate, gitremtab, 0)
ktrans    =         (ktrans*0.5) + 0.5

anoise    pinker
attack    oscil     anoise*ktrans*0.3*kamp, kfqc*8
kvibamp   linseg    0, idur*0.3, 0, idur*0.4, 0.009, idur*0.3, 0
kvibfrq   linseg    0, idur*0.3, 5, idur*0.7, 3
kvib      vibr      kvibamp, kvibfrq, -1

amod1     oscil     kfqc*(kndx1+ktrans), kfqc*1.007, -1, (itie == 1 ? -1 : 0)
amod2     oscil     kfqc*3*(kndx2+ktrans), kfqc*2.01, -1, (itie == 1 ? -1 : 0)
amod3     oscil     kfqc*4*(kndx3+ktrans), kfqc*5, -1, (itie == 1 ? -1 : 0)
asig      oscili    kamp, (kfqc+amod1+amod2+amod3)*(1+kvib), gi_altfm, (itie == 1 ? -1 : 0)
asig2     =         asig * attack
asig      =         (asig + attack) * linseg(itie, limit(idur*0.1, 0.05, 0.1), 1, idur, 1)

          xout      asig*0.8
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
krate     init      4                                           ; Tremolo (Hz), 0.5 to 12
kint      init      0.4                                         ; Intensity, 0 to 1
ksend     init      0.15                                        ; Reverb, 0 to 1
kenv      linen     iamp, .25, p3, .4
kcps      init      icps
asig      wobstrings kenv, kcps, i(krate), i(kint)
aL        =         asig
aR        =         asig
          outs      aL*.85, aR*.85
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                                          ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL*.85, aR*.85
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
