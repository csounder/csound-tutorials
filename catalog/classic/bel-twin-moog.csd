<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-twin-moog.csd: Twin Moog for the Bela
; Richard Boulanger. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kvol      init      .9    ; Volume, 0 to 1
kpwR      init      .5    ; Speed of the pulse width, 0.01 to 3
kCut      init      1800  ; Cutoff, 80 to 4000
kRes      init      .2    ; Resonance, 0.01 to 0.88
kAtk      init      .01   ; Attack in seconds, 0.001 to 1
kRel      init      .5    ; Release in seconds, 0.01 to 1
iamp      =         p5/127*.16
kcps      =         cpsmidinn(p4)
klfo      lfo       .4, kpwR, 1
klfo      =         klfo+.5
asigL     vco2      iamp, (kcps+rnd(.43))*1.01, 2, klfo, 1, .25
asigR     vco2      iamp, kcps+rnd(.43), 2, klfo, 1, .25
kCut      port      kCut, .01
afiltL    moogvcf2  asigL, kCut+rnd(30), kRes+rnd(.1)
afiltR    moogvcf2  asigR, kCut+rnd(40), kRes+rnd(.1)
kgate     madsr     i(kAtk), .1, .7, i(kRel)
          outs      (afiltL+asigL)*kgate*kvol, (afiltR+asigR)*kgate*kvol
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 36 100
i 1 0.6 0.66 48 80
i 1 1.2 0.66 51 90
i 1 1.8 0.66 55 85
i 1 2.4 0.66 48 95
i 1 3   0.66 58 110
i 1 3.6 0.66 55 90
i 1 4.2 0.66 53 80
i 1 4.8 3    36 80
i 1 4.8 3    48 80
i 1 4.8 3    55 80
i 1 4.8 3    58 80
e
</CsScore>
</CsoundSynthesizer>
