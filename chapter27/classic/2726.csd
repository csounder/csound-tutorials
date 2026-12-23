<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2726.csd: LPC Cross-Synthesis
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2726              ; LPC CROSS-SYNTHESIZER
idur1     =         p3
idur2     =         p5
ktimp     line      0, idur1, idur2
krmsr, krmso, kerr, kcps lpread ktimp, p6
asig      soundin   p7
aout      lpreson   asig
aout      balance   aout, asig
          outall    aout*p4
          endin
</CsInstruments>
<CsScore>
; GLASS, FILTERED BY THE VOICE (2726)
; ins   strt  dur   gain  srcdur  analysis       sound
i 2726  0     2.12  .31   .27     "a3_1.lpc"     "glass.aif"

; THE VOICE, FILTERED BY THE GLASS (2727)
; ins   strt  dur   gain  srcdur  analysis       sound
i 2726  2.52  .27   .38   2.12    "glass_1.lpc"  "a3.aif"
</CsScore>
</CsoundSynthesizer>
