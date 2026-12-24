<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05i02.csd: Transpose with the Phase Vocoder
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

gifftsize =         1024
gioverlap =         gifftsize / 4
giwinsize =         gifftsize
giwinshape =         1  ; von-Hann window

          instr     1   ; scaling by a factor
ain       soundin   "fox.wav"
fftin     pvsanal   ain, gifftsize, gioverlap, giwinsize, giwinshape
fftscal   pvscale   fftin, p4
aout      pvsynth   fftscal
          outall    aout*.85
          endin

          instr     2   ; scaling by a cent value
ain       soundin   "fox.wav"
fftin     pvsanal   ain, gifftsize, gioverlap, giwinsize, giwinshape
fftscal   pvscale   fftin, cent(p4)
aout      pvsynth   fftscal
          outall    (aout/3)*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 3 1  ; original pitch
i 1 3 3 .5  ; octave lower
i 1 6 3 2  ; octave higher
i 2 9 3 0
i 2 9 3 400  ; major third
i 2 9 3 700  ; fifth
e
</CsScore>
</CsoundSynthesizer>
