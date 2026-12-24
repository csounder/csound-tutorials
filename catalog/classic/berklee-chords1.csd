<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-chords1.csd: Chord from Partials
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

k1        linseg    0, p3/4, .5, p3/4, .75, p3/4, 1, p3/4, 0
k2        linseg    0, p3/3, 1, p3/3, .5, p3/3, 0
k3        linseg    0, p3*.6, 1, p3*.4, 0
k4        linseg    0, p3*.1, 1, p3*.1, .9, p3*.7, .9, p3*.1, 0
k5        linseg    0, p3*.8, 0, p3*.05, 1, p3*.1475, 1, p3*.0025, 0

a1        oscili    ampdb(p4*k4), cpspch(p5), 1
a2        oscili    ampdb(p4*k1), cpspch(p5+.08), 1
a3        oscili    ampdb(p4*k2), cpspch(p5+1.03), 1
a4        oscili    ampdb(p4*k3), cpspch(p5+.04), 1
a5        oscili    ampdb(p4*k5), cpspch(p5), 1
a6        oscili    ampdb(p4*k5), cpspch(p5+.07), 1
a7        oscili    ampdb(p4*k5), cpspch(p5+1.02), 1

          outall    (a1+ a2 + a3 + a4 + a5 + a6 + a7)/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .5 .33333 .25 .2 .16667 .142857 .125 .11111 .1

;   strt dur dB freq.
i 1 0    30  70 8.05
i 1 0    30  65 8.047
i 1 0    30  68 8.053
i 1 0    30  70 6.05
e
</CsScore>
</CsoundSynthesizer>
