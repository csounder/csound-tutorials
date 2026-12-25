<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-deep-phaser.csd: Deep Phaser
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gi_phasshape ftgen     0, 0, 16384, 6, 1, 16384*0.05, -0.1, 16384*0.35, -1, 16384*0.4, -0.75, 16384*0.2, 1 ; 0.5 128 1 128 0 129 -1

; Using Sean Costello's string phaser shape.
; kspd is flange cycle in hz. Negative values allowed, and changes direction of flange.
; iphs is initial phase of shape
; note kord is actually i-time and must be > 1
; includes a degree of randomness
          opcode    deepphas1, a, akikjj
asource, kspd, iord0, kfdbk, iphs0, ishapefn0 xin
iord      =         iord0
iphs      =         iphs0
ishapefn  =         ishapefn0
; gideepflangeshape ftgenonce 0, 0, 16384, 9, 0.5, -1, 0
iphs      =         (iphs == -1 ? 0.25 : iphs)
ishapefn  =         (ishapefn == -1 ? gi_phasshape : ishapefn)
iord      limit     iord, 1, 4999

kfreq     =         oscili(1500, kspd, ishapefn, iphs) + 1501
; kmod   = limit(kfreq + jspline:k(kfreq * 0.3, 1, 5), 5, 7000)
kmod      =         kfreq + jspline:k(kfreq * 0.3, 1, 5)
aout      phaser1   asource*0.6, kmod, k(iord), kfdbk, iphs
          xout      aout
          endop

          instr     1
kspd      init      0.2                                         ; Speed (Hz), -3 to 3
kfdbk     init      0.7                                         ; Feedback, 0 to 0.95
ain       diskin2   "celloop1.wav", 1, 0, 1
asig      deepphas1 ain, kspd, 8, kfdbk, .25, -1
          outs      asig*.66, asig*.66
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
