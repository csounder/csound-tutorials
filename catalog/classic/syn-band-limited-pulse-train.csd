<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-band-limited-pulse-train.csd: Pulse Train, Plain and Bright
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; Generate a band-limited pulse train.
asrc      buzz      .61, 440, 20, 1
          outall    asrc
          endin

          instr     2
; Generate a band-limited pulse train.
asrc      buzz      .61, 440, 20, 1
; Emphasize the highs.
a1        diff      asrc
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 1 0 1
i 2 2 1
e
</CsScore>
</CsoundSynthesizer>
