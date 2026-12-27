<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-gritty-fm.csd: Gritty FM and VCO
; Steven Yi. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; ; global bus
gabusL    init      0
gabusR    init      0

          instr     S1
ifreq     =         200
imodfreq  =         ifreq * 3

kmod      =         oscili:k(imodfreq * 3, imodfreq)
kmod      *=        lfo(.5, .3) + .5
asig      =         vco2(1, ifreq + kmod)
asig      +=        vco2(.5, ifreq * 2 + kmod * .5, 2, .25)

asig      =         zdf_ladder(asig, cpsoct(10 + lfo(2, .1)), .5)

asig      *=        0.2

gabusL    =         gabusL + asig
gabusR    =         gabusR + asig

          endin

          instr     S2
ifreq     =         800
imodfreq  =         ifreq * 5

kmod      =         oscili:k(imodfreq * 3, imodfreq)
kmod      *=        lfo(.5, .3) + .5
asig      =         vco2(1, ifreq + kmod)
asig      +=        vco2(.5, ifreq * 2 + kmod * .5, 2, .25)

asig      =         zdf_ladder(asig, cpsoct(10 + lfo(2, .1)), .5)

asig      *=        0.2

gabusL    =         gabusL + asig
gabusR    =         gabusR + asig

          endin

          instr     S3
ifreq     =         1100
imodfreq  =         ifreq

kfreq     =         ifreq * semitone(lfo(12, .1, 5))

kmod      =         oscili:k(imodfreq * 2, imodfreq)
kmod      *=        lfo(.5, .3) + .5
asig      =         vco2(1, kfreq + kmod)
asig      +=        vco2(.5, kfreq * 2 + kmod * .5, 2, .25)

asig      =         zdf_ladder(asig, cpsoct(9.5 + lfo(2, 1.734)), .5)

asig      *=        0.2

gabusL    =         gabusL + asig
gabusR    =         gabusR + asig

          endin

          instr     Mixer
a1        =         gabusL
a2        =         gabusR

ar1, ar2  reverbsc  a1, a2, 0.7, 10000

a1        =         ntrpol(a1, ar1, 0.2)
a2        =         ntrpol(a2, ar2, 0.2)

          outs      a1, a2

gabusL    =         0
gabusR    =         0
          endin
</CsInstruments>
<CsScore>
i "S1"    0  30
i "S2"    6  24
i "S3"    12 18
i "Mixer" 0  32
e
</CsScore>
</CsoundSynthesizer>
