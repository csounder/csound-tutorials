<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-metro-chance.csd: A Metronome that Throws Dice
; Rory Walsh. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
ktime     init      0.5
k1        metro     abs(ktime)+2
          if(k1==1) then
ktime     rand      8   ; generate random freq for metro
kdur      rand      5   ; random duration for instr 1
kfreq     rand      12  ; random freq for instr 2

          event     "i", 2, 0, abs(kdur)+3, kfreq
          endif
          endin

          instr     2
          setksmps  1
kenv      expon     10000, p3, 0.01
a1        oscil     kenv, cpspch(7+(abs(p4)/100)), 1
          outall    a1/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 0 1
i 1 0 36
</CsScore>
</CsoundSynthesizer>
