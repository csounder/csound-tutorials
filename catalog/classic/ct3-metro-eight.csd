<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-metro-eight.csd: Three Metronomes and a Table
; Rory Walsh. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
kndx      init      1
ktime     init      1
k1        metro     abs(ktime*2)+2
          if(k1==1) then
ktime     tab       kndx%8, p4
          event     "i", 2, 0, 5, p5
kndx      =         kndx+1
          endif
          endin

          instr     2
          setksmps  1
kenv      expon     10000, p3, 0.01
a1        oscil     kenv, p4, 1
          outall    a1/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 0 1
f 2 0 8 2 1 0.5 1 0.5 2 0.1 1 0.3
f 3 0 4 2 0.5 2 1 0.25 1 1 1 1
f 4 0 4 2 3 2 10 0.25 1 4 1 4
i 1 0 36 2 160
i 1 4 36 3 240
i 1 8 36 4 100
</CsScore>
</CsoundSynthesizer>
