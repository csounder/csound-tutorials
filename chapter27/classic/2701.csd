<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2701.csd: Basic Additive Resynthesis
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2701              ; BASIC ADDITIVE RESYNTHESIZER
iamod     =         p4
ifmod     =         p5
ismod     =         p6
asig      adsyn     iamod, ifmod, ismod, p7
          outall    asig
          endin
</CsInstruments>
<CsScore>
; 50 PARTIALS OF 100 HZ (2701)
; ins   strt  dur  amp  freq  speed  file
i 2701  0     .27  2.3  1     1      "a3_1.het"

; 40 PARTIALS OF 200 HZ (2702)
; ins   strt  dur  amp  freq  speed  file
i 2701  0.67  .27  2.2  1     1      "a3_2.het"

; HIGHER, AND TWICE AS LONG (2703)
; ins   strt  dur  amp  freq  speed  file
i 2701  1.34  .54  2.1  1.2   .5     "a3_2.het"
</CsScore>
</CsoundSynthesizer>
