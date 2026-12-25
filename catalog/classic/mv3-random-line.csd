<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-random-line.csd: A Sine Wave on a Random Line
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Simple sine at 440Hz
ares      randi     1, p4
ares      =         ares+1.2

k1        linen     .854, 0.1, p3, 0.1
a1        oscili    k1, 440*ares, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

;   frequency of randomi
i 1 0         10 .1
</CsScore>
</CsoundSynthesizer>
