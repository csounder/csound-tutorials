<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-cookfilter.csd: Low-Pass Above, High-Pass Below
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; lowpass (+)Signal, highpass (-)Signal (Unusual distortion)

ilevl     =         p4  ; Output level
ifreq     =         p5  ; Crossover frequency in Hz

ain       soundin   "marimba.aif"

aflt1     butterlp  ain, ifreq
aflt2     butterhp  ain, ifreq

apos      limit     aflt1, 0, 1
aneg      limit     aflt2, -1, 0

amix      =         apos + aneg

          outall    amix*ilevl

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Freq(Hz)
i 1 0.00 1.47 1.00 1000
e
</CsScore>
</CsoundSynthesizer>
