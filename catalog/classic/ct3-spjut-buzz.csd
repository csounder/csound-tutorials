<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-spjut-buzz.csd: Buzz that Glides
; Erik Spjut. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     4
iharm     =         p6
a1        linseg    0, 0.05, .854, p3-0.1, .854, 0.05, 0, 1, 0
afreq     expon     p4, p3, p5
a2        buzz      1, afreq, iharm, 1, -1
          outall    a1*a2
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
;    st  dur     strt    end         #harmonics
;                Hz      Hz
i 4 0 10 20 10000 40
e
</CsScore>
</CsoundSynthesizer>
