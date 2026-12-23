<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 606.csd: A Brighter FM for a Louder Note
; Stephen David Beck. From The Csound Book, chapter 6. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     606                      ; FM WITH MODULATION INDEX MAPPED TO AMPLITUDE
imodind   =         p4/20                    ; SCALES MOD INDEX TO 0-5
iattmod   =         1/(imodind+1)            ; SCALES MOD ATT TO INDEX
kenv      linen     ampdbfs(p4-96), .1, p3, .1 ; AMP ENVELOPE
kmodenv   linen     imodind, iattmod, p3, .1 ; MOD INDEX ENV
asig      foscil    kenv, cpspch(p5), 1, 1, kmodenv, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine

; ins  strt  dur  dB  pch
i 606  0     1    80  8.00
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    90  .
</CsScore>
</CsoundSynthesizer>
