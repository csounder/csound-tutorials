<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-split-distortion.csd: Low Up, High Down
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                   ; lowpass (+)Signal, highpass (-)Signal (Unusual distortion)

ilevl     =         p4                  ; Output level
ifreq     =         p5                  ; Crossover frequency in Hz

ain       diskin2   "fox.wav", 1, 0, 1  ; the live input

aflt1     butterlp  ain, ifreq
aflt2     butterhp  ain, ifreq

apos      limit     aflt1, 0, 32768
aneg      limit     aflt2, -32768, 0

amix      =         apos + aneg

          outall    amix*ilevl

          endin
</CsInstruments>
<CsScore>
;   Strt Leng  Levl Freq(Hz)
i 1 0.00 11.47 1.00 1000
</CsScore>
</CsoundSynthesizer>
