<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-hydrogen-spectrum.csd: The Hydrogen Atom as a Chord
; Takahiko Tsuchiya. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     1, 0, 4096, 10, 1
          instr     1
iamp      =         ampdbfs(-22)
aampenv   madsr     .1, 0, 1, .1
aamp      =         iamp * aampenv
ibasefreq =         cpsmidinn(p4)
iformulaNum =         p5  ; 1 Lyman, 2 Balmer, 3 Paschen
iformula  =         1/iformulaNum^2-1/(p6+iformulaNum)^2
; the higher num formula lowers the pitch with * 1/n^2.
; adjust the range by multiplying-back the same amount to the whole.
iadjust   =         iformulaNum^2
kfreq     =         ibasefreq * iformula * iadjust
asig      oscil     aamp, kfreq, 1
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; p4 = MIDI key of the series, p5 = which series, p6 = which line of the spectrum
i 1 0.00  4.40 72 1 1
i 1 0.25  4.15 72 1 2
i 1 0.50  3.90 72 1 3
i 1 0.75  3.65 72 1 4
i 1 1.00  3.40 72 1 5
i 1 1.25  3.15 72 1 6
i 1 1.50  2.90 72 1 7
i 1 1.75  2.65 72 1 8
i 1 2.00  2.40 72 1 9
i 1 2.25  2.15 72 1 10
i 1 4.00  4.40 72 2 1
i 1 4.25  4.15 72 2 2
i 1 4.50  3.90 72 2 3
i 1 4.75  3.65 72 2 4
i 1 5.00  3.40 72 2 5
i 1 5.25  3.15 72 2 6
i 1 5.50  2.90 72 2 7
i 1 5.75  2.65 72 2 8
i 1 6.00  2.40 72 2 9
i 1 6.25  2.15 72 2 10
i 1 8.00  4.40 72 3 1
i 1 8.25  4.15 72 3 2
i 1 8.50  3.90 72 3 3
i 1 8.75  3.65 72 3 4
i 1 9.00  3.40 72 3 5
i 1 9.25  3.15 72 3 6
i 1 9.50  2.90 72 3 7
i 1 9.75  2.65 72 3 8
i 1 10.00 2.40 72 3 9
i 1 10.25 2.15 72 3 10
i 1 12.00 4.40 67 2 1
i 1 12.25 4.15 67 2 2
i 1 12.50 3.90 67 2 3
i 1 12.75 3.65 67 2 4
i 1 13.00 3.40 67 2 5
i 1 13.25 3.15 67 2 6
i 1 13.50 2.90 67 2 7
i 1 13.75 2.65 67 2 8
i 1 14.00 2.40 67 2 9
i 1 14.25 2.15 67 2 10
e 17
</CsScore>
</CsoundSynthesizer>
