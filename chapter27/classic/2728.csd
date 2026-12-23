<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2728.csd: LPC and Additive Cross-Synthesis
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2728              ; LPC-ADDITIVE CROSS-SYNTHESIZER
idur1     =         p3
idur2     =         p5
ktimp     line      0, idur1, idur2
krmsr, krmso, kerr, kcps lpread ktimp, p6
asig      adsyn     krmso/32768, 1+kerr, .1, p7
          outall    asig*p4
          endin
</CsInstruments>
<CsScore>
; THE VOICE, CONTROLLED BY THE GLASS (2728)
; ins   strt  dur   gain  srcdur  analysis       partials
i 2728  0     2.7   11    2.12    "glass_1.lpc"  "a3_1.het"

; THE GLASS, CONTROLLED BY THE VOICE (2729)
; ins   strt  dur   gain  srcdur  analysis       partials
i 2728  3.1   21.2  12    .27     "a3_1.lpc"     "glass_1.het"
</CsScore>
</CsoundSynthesizer>
