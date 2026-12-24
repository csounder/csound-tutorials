<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-distort.csd: Plucked Strings Through an Amplifier
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; distort1.orc
; Initialize the global variables.

gadist    init      0

          instr     1
iamp      =         p4
ifqc      =         cpspch(p5)
asig      pluck     iamp, ifqc, ifqc, 0, 1
gadist    =         gadist + asig
          endin

          instr     50
kpre      init      p4
kpost     init      p5
kshap1    init      p6
kshap2    init      p7
aout      distort1  gadist, kpre, kpost, kshap1, kshap2

          outs      aout/32768, aout/32768

gadist    =         0
          endin

; distort1.orc
</CsInstruments>
<CsScore>
; distort1.sco
;   Sta Dur Amp   Pitch
i 1 0.0 3.0 10000 6.00
i 1 0.5 2.5 10000 7.00
i 1 1.0 2.0 10000 7.07
i 1 1.5 1.5 10000 8.00

;    Sta Dur PreGain PostGain Shape1 Shape2
i 50 0   3   2       1        0      0
e
; distort1.sco
</CsScore>
</CsoundSynthesizer>
