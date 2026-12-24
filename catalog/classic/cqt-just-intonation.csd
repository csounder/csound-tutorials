<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-just-intonation.csd: Equal Temperament and Just Intonation
; Unknown author. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Equal temperament
; p4 in pitch class
          xtratim   0.3
aenv      linenr    0.4, 0.01, 0.3, 0.01
aout      oscili    aenv, cpspch(p4), 1
          outs      (aout*p5)*.61, (aout*(1-p5))*.61
          endin

          instr     2  ; Just intonation
; p4 in interval fraction
          xtratim   0.3
aenv      linenr    0.4, 0.01, 0.3, 0.01
aout      oscili    aenv, p4 * cpspch(8.00), 1
          outs      (aout*p5)*.61, (aout*(1-p5))*.61
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
; Equal tempered
i 1 0   3 8.00 0
i . 0   . 9.00 1
i . +   . 8.00 0
i . ^+0 . 8.07 1
i . +   . 8.00 0
i . ^+0 . 8.04 1
i . +   . 8.00 0
i . ^+0 . 8.10 1
i . +   . 8.00 0
i . ^+0 . 8.04 1
i . ^+0 . 8.07 0
i . ^+0 . 8.10 1
i . +   . 8.00 1
i . ^+0 . 8.04 1
i . ^+0 . 8.07 0
i . ^+0 . 8.10 0
s
; Now with just intonation

i 2 0   3 1    0
i . 0   . 2    1
i . +   . 1    0
i . ^+0 . 1.5  1
i . +   . 1    0
i . ^+0 . 1.25 1
i . +   . 1    0
i . ^+0 . 1.75 1
i . +   . 1    0
i . ^+0 . 1.25 1
i . ^+0 . 1.5  0
i . ^+0 . 1.75 1
i . +   . 1    1
i . ^+0 . 1.25 1
i . ^+0 . 1.5  0
i . ^+0 . 1.75 0
e
</CsScore>
</CsoundSynthesizer>
