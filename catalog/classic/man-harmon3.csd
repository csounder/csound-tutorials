<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-harmon3.csd: Harmonizer with Three Voices
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ilow      =         p4                                  ; lowest value to harmonize
aout      diskin2   "sing.wav", 1, 0, 1
koct, kamp pitch     aout, .01, 6, 10, 10               ; track pitch
asig      harmon3   aout, koct, .9, 1.5, 0.7, 0, ilow
          outs      (asig + aout)*.4, (asig + aout)*.4  ; mix dry&wet signal

          endin
</CsInstruments>
<CsScore>
i 1 0 2.2 8.8
i 1 3 2.2 8.2
i 1 6 2.2 7.0

e
</CsScore>
</CsoundSynthesizer>
