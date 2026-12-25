<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-schillinger.csd: Schillinger's Interference of Two Meters
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1

ka        =         p4       ; major generator (a)

kb        =         p5       ; minor generator (b)

kaxkb     =         ka * kb  ; a x b

kaphasetime =         ka / kaxkb

kbphasetime =         kb / kaxkb

ktime     =         p3

ktempo    =         60/ p6

          schedkwhen 1, ktempo * kaphasetime, kb, 2, 0, kaphasetime/ 2

          schedkwhen 1, ktempo * kbphasetime, ka, 2, 0, kbphasetime/ 2

          endin

          instr     2

a1        oscil     .427, 440, 1

          outall    a1

          endin

          instr     3

a1        oscil     .427, 880, 1

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
; instr strt dur magen mingen tempo
i 1     0    40  7     3      40

e
</CsScore>
</CsoundSynthesizer>
