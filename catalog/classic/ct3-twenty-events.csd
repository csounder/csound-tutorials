<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-twenty-events.csd: Twenty Notes from One Loop
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        init      0
begin:
          event     "i", 2, 0, 10, 0.5/(k1+1), 100*k1
k1        =         k1 +1
          if (k1 < 20) kgoto begin
          turnoff
          endin

          instr     2
a1        oscili    p4, p5, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 1 0 1
</CsScore>
</CsoundSynthesizer>
