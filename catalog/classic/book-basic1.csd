<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-basic1.csd: Slur with One Oscillator
; Richard Dobson. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; basic1.orc
; USED TO MAKE A SIMPLE SLURRING INSTRUMENT, FOR EXAMPLE
; HENCE THE abs(p3) USAGE

          instr     1
idur      =         abs(p3)                   ; p3 IS NEGATIVE FOR A HELD NOTE
ir        tival                               ; IS THIS A TIED NOTE?
katt      line      p4, idur, 0               ; PRIMARY ENVELOPE
          if ir==0 kgoto tone                 ; NO EXPREESSION IF FIRST NOTE
kslur     linseg    0, idur/2, p4, idur/2, 0  ; SIMPLE SWELL ON TIED NOTES
katt      =         katt+kslur
tone:
asig      oscil     katt, p5, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
; basic1.sco
; TO DEMO SIMPLE TIE MECHANISM FOR A SLUR

f 1 0 512 10 1  ; SIMPLE SINEWAVE INSTRUMENT
; NEG p3 FOR A HELD NOTE, NB: MUST USE abs(p3) IN ORC!
i 1 0   -3  .61  451  ; HELD NOTE, BUT p3 STILL CONTROLS ENVELOPE
i 1 1.5 1.5 .153 512  ; NO EXPRESSION: TIED NOTE TAKES AMP FROM PREVIOUS NOTE!
e
</CsScore>
</CsoundSynthesizer>
