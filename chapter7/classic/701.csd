<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 701.csd: A Simple Legato Instrument
; Richard W. Dobson. From The Csound Book, chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     701                      ; A SIMPLE LEGATO INSTRUMENT
idur      =         abs(p3)                  ; NEED POSITIVE DUR FOR ENVELOPE
ir        tival                              ; FIND OUT IF THIS IS A TIED NOTE
i1        =         -1                       ; SET OSCIL PHASE FOR A TIED NOTE
          tigoto    slur                     ; SKIP REINIT OF ENV ON TIED NOTES
i1        =         0                        ; FIRST NOTE, SO RESET OSCIL PHASE
katt      line      p4, idur, 0              ; OVERALL ENVELOPE
slur:
if ir == 0 kgoto tone                        ; NO SWELL IF FIRST NOTE
kslur     linseg    0, idur/2, p4, idur/2, 0 ; SIMPLE SWELL SHAPE
katt      =         katt+kslur               ; ADD SWELL TO PRIMARY ENVELOPE
tone:
asig      oscili    katt, cpspch(p5), 1, i1  ; REINIT PHASE IF FIRST NOTE
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1 0.95 0.1 0.05 0.01 0.001 ; a flute-like wave

; p4: the held note sets the first level, the tied note sets the swell
; ins  strt  dur  amp   pch
i 701  0     -3   0.6   8.09
i 701  1.5   1.5  0.15  9.00
</CsScore>
</CsoundSynthesizer>
