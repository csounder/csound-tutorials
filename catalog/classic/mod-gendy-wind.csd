<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-gendy-wind.csd: A Note That Starts the Next One
; Tetsuya Miwa. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          schedule  1, 0, 1, 110, 1
          schedule  1, .02, 1, 330, 0
          schedule  1, 0.05, 1, 770, 1
iw        ftgen     1, 0, 64, 7, 0, 32, 1, 0, -1, 32, 0
          instr     1999  ; the end
          event_i   "e", 0, 45
          endin

          instr     1
ke        linseg    0, .01, .2, .6, 0
as        oscil     ke, p4, 1
          outs      as*p5, as*(1-p5)
          schedule  1, .1, 1, (p4*1.09)%4053, 1-p5
          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
