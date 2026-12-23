<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2705.csd: Resynthesis of Glass and a Gong
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2705              ; ADDITIVE RESYNTHESIZER
asig      adsyn     p4, p5, p6, p7
          outall    asig
          endin
</CsInstruments>
<CsScore>
; BREAKING GLASS, 50 PARTIALS OF 100 HZ (2705)
; ins   strt  dur  amp  freq  speed  file
i 2705  0     2.1  3.5  1     1      "glass_1.het"

; BREAKING GLASS, 40 PARTIALS OF 200 HZ (2706)
; ins   strt  dur  amp  freq  speed  file
i 2705  2.5   2.1  4.2  1     1      "glass_2.het"

; GONG, 50 PARTIALS OF 100 HZ (2707)
; ins   strt  dur  amp  freq  speed  file
i 2705  5     4.4  2.2  1     1      "gong1_1.het"

; GONG, 40 PARTIALS OF 200 HZ (2708)
; ins   strt  dur  amp  freq  speed  file
i 2705  9.8   4    1.9  1     1      "gong1_2.het"
</CsScore>
</CsoundSynthesizer>
