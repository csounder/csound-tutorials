<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pvsbandr.csd: Spectral Band-Reject
; Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; example written by joachim heintz 2009

          instr     1
Sfile     =         "fox.wav"
klowcut   =         100
klowfull  =         p4
khighfull =         p5
khighcut  =         2000
ain       soundin   Sfile
fftin     pvsanal   ain, 1024, 256, 1024, 1                     ; fft-analysis of the audio-signal
fftbp     pvsbandr  fftin, klowcut, klowfull, khighfull, khighcut ; band reject
abp       pvsynth   fftbp                                       ; resynthesis
          outs      abp*2.6, abp*2.6
          endin
</CsInstruments>
<CsScore>
; lowfull highfull
i 1 0 3 200 1900
i 1 + 3 100 1500
e
</CsScore>
</CsoundSynthesizer>
