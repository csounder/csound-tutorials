<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-schedulek.csd: Notes in the Middle of a Note
; Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; By Stefano Cucchi 2024

          instr     1

kfreqnote randomh   0.1, 6.3, 2
kTrigger  metro     kfreqnote
          if kTrigger == 1 then  ;

          schedulek 10, 0, 0.1   ; call the instrument
          endif

          endin

          instr     10

a1        oscili    0.2, 440, 2
          outs      a1*4.3, a1*4.3

          endin
</CsInstruments>
<CsScore>
f 2 0 4096 10 1 0.9 0.8 0.7 0.6

i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
