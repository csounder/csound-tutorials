<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-from-rhythm-to-tone.csd: From a Rhythm to a Tone
; Unknown author. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          maxalloc  1, 60

; polyphony-dependent arpeggiators

gindx     init      0
garvb     init      0

          instr     1
knotes[]  fillarray 0, 1, 2, 3, 4, 5, 6, 7

kenv      expsegr   1, 0.8, 0.001
asig      oscil     kenv, cpsmidinn(p4+knotes[gindx]), 2
gindx     +=        1
gindx     =         gindx % 8

garvb     +=        asig

          outs      asig*.3, asig*.3
          endin

          instr     2
S_line    sprintf   "i1 0 .01 %d", p5
ktrig     metro     1000/(30000./p4)
          scoreline S_line, ktrig
          endin

          instr     99
al, ar    reverbsc  garvb, garvb, 0.8, 12000
          outs      al*.3, ar*.3
          clear     garvb
          endin
</CsInstruments>
<CsScore>
f 2 0 16 10 1 .5 .333 .25 .2
i 2  0  6  40  36
i 2  6  6  80  72
i 2  12 8  160 60
i 2  20 8  320 84
i 99 0  32
e
</CsScore>
</CsoundSynthesizer>
