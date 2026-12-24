<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-am.csd: Classic Amplitude Modulation
; Eduardo Reck Miranda. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; am.orc
          instr     1
; p4  =  modulation index (mi)
; p5  =  modulator frequency (fm)
; p6  =  carrier amplitude (ac)
; p7  =  carrier frequency (fc)

am        =         p4*p6  ; modulator amplitude (am)
kenv      linen     1, 0.1, p3, 0.05
amod      oscili    am, p5, 1
acar      oscili    amod+p6, p7, 1
          outs      acar*kenv, acar*kenv
          endin
</CsInstruments>
<CsScore>
; am.sco
f 1 0 4096 10 1
; pfields:
; p4 = modulation index (mi)
; p5 = modulator frequency (fm)
; p6 = carrier amplitude (ac)
; p7 = carrier frequency (fc)
i 1 0 1.9 0   0      .305 196.0
i 1 2 1.9 0.5 16.32  .305 196.0
i 1 4 1.9 1   21.87  .305 196.0
i 1 6 1.9 1.5 130.81 .305 196.0
i 1 8 2   2   97.9   .305 196.0
e
</CsScore>
</CsoundSynthesizer>
