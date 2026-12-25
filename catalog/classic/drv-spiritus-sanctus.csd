<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-spiritus-sanctus.csd: Spiritus Sanctus 2
; Arthur B. Hunkins. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gklh      init      4

          instr     1

kold      init      0
kchord    randomh   4, 8.99, .2           ; the original had five buttons
gklh      =         int(kchord)
gkamp     =         .7+.25*lfo:k(1, .07)  ; the sliders move by themselves here
gkamp     tab       gkamp * 511, 2
gkamp     =         gkamp * 12000
gkamp     port      gkamp, .2
kmul      =         .75+.25*lfo:k(1, .05)
kmul      =         kmul * .82
kmul      port      kmul, .2
knh       =         .5+.5*lfo:k(1, .031)
knh       =         (knh * 16) + 4
knh       port      knh, .2
gkrand    =         .5+.4*lfo:k(1, .06)
gkrand    =         (gkrand == 0? kold: gkrand)
kold      =         gkrand
gkrand    =         gkrand * .6
gkrand    port      gkrand, .1
krand     rspline   -gkrand, gkrand, .6 * gklh, gklh
krand     port      krand, .01
aout      gbuzz     gkamp + (krand * gkamp), 200, knh, gklh, kmul, 1
          outs      aout/32768, (aout * .7)/32768

          endin

          instr     2

kold      init      0
kmul      =         .75+.25*lfo:k(1, .043)
kmul      =         kmul * .82
kmul      port      kmul, .2
knh       =         .5+.5*lfo:k(1, .037)
knh       =         (knh * 16) + 4
knh       port      knh, .2
kfreq     =         .5+.4*lfo:k(1, .09)
kfreq     =         (kfreq == 0? kold: kfreq)
kold      =         kfreq
kfreq     =         kfreq * .15
krand     rspline   -gkrand, gkrand, .6 * gklh, gklh
krand     port      krand, .01
aout      gbuzz     gkamp + (krand * gkamp), 200.05 + kfreq, knh, gklh, kmul, 1
          outs      (aout * .7)/32768, aout/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 11 16 1 .012
f 2 0 512 16 0 512 .8 1
i 1 0 60
i 2 0 60
e
</CsScore>
</CsoundSynthesizer>
