<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-thing.csd: Thing
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; P3 = DURATION
; P4 = START AMPLITUDE
; P5 = END AMPLITUDE
; P6 = FREQUENCY

          instr     1
kenv      line      p4, p3, p5
anoise    randi     kenv, 500
acenter   oscili    anoise, p6, 1
          outall    acenter
          endin
</CsInstruments>
<CsScore>
; thing.sco

f 1 0 16384 10 1 .9

i 1 0 3 .885 .443 50
f 0 3.5
s
i 1 0 3 .885 .443 80
f 0 3.5
s
i 1 0 3 .885 .443 100
f 0 3.5
s
i 1 0 3 .885 .443 220
e
</CsScore>
</CsoundSynthesizer>
