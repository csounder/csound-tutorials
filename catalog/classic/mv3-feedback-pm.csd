<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-feedback-pm.csd: Phase Modulation with Feedback
; Steven Yi. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; feedback PM - feedback moves towards saw
          instr     PMFBSaw
          setksmps  1
ifreq     =         p4
iamp      =         p5

kfb       =         linseg(0, p3 * .5, 0.3, p3 * .5, 0)

aphs      =         phasor(ifreq)

; init for feedback
acar      init      0
acar      =         tablei(aphs+(acar*kfb), 1, 1, 0, 1)
acar      *=        linen:a(1, 0.1, p3, 0.1) * iamp

          outs      acar, acar
          endin

; ; feedback PM - feedback moves towards square
          instr     PMFBSquare
          setksmps  1
ifreq     =         p4
iamp      =         p5

kfb       =         linseg(0, p3 * .5, 0.3, p3 * .5, 0)

aphs      =         phasor(ifreq)

; init for feedback
acar      init      0
acar      =         tablei(aphs+(acar*acar*kfb), 1, 1, 0, 1)
acar      *=        linen:a(1, 0.1, p3, 0.1) * iamp

          outs      acar, acar
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; Sine wave for table 1
i "PMFBSaw"    0 8 440 0.5
i "PMFBSquare" 9 8 440 0.5
</CsScore>
</CsoundSynthesizer>
