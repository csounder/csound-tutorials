<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-fm-strings.csd: FM Strings
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gi_altfm  ftgen     0, 0, 17, 2, 0, .2, .3, 0.8, 1.0, 0.8, 0.5, 0.2, 0, -0.3, -0.5, -0.8, -1.0, -0.9, -0.7, -0.3, 0 ; casio

          opcode    stringsfm, a, kkjj
kamp, kfqc, inoisdur0, intens0 xin
inoisdur  =         inoisdur0
intens    =         intens0
idur      =         abs(p3)
itie      tival
ireverse  =         0
          if (itie == 1) then
intens    =         0
inoisdur  =         0
          else
          if (intens == -1) then
intens    =         3
          else
          if (intens < 0) then
ireverse  =         1
intens    =         abs(intens)
          endif
intens    *=        10
          endif
          if (inoisdur == -1) then
inoisdur  limit     idur*0.08, 0.05, 0.1
          else
inoisdur  limit     idur*inoisdur, 0.08, idur
          endif
          endif
; intens = (intens == -1 ? 3 : (intens * 10))
kndx1     =         7.5/log(kfqc)
kndx2     =         15/sqrt(kfqc)
kndx3     =         1.25/sqrt(kfqc)

ktrans    linseg    (ireverse == 1 ? 0.1 : intens), inoisdur, (ireverse == 1 ? intens : 0.1), 1, 0.1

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

ksend     init      0.15                                        ; Reverb, 0 to 1
kenv      linen     iamp, .25, p3, .4
kcps      init      icps
asig      stringsfm kenv, kcps
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                                          ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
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
