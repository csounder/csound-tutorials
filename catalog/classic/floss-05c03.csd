<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05c03.csd: Two Bandpass Filters
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

          instr     1
aSig      vco2      0.5, 150            ; input signal is a sawtooth waveform
kcf       expon     20, p3, 10000       ; rising cutoff frequency
aSig      reson     aSig, kcf, kcf*0.1, 1 ; filter audio signal
          outall    aSig                ; send filtered audio to output
          endin

          instr     2
aSig      vco2      0.5, 150            ; input signal is a sawtooth waveform
kcf       expon     20, p3, 10000       ; rising cutoff frequency
aSig      butbp     aSig, kcf, kcf*0.1  ; filter audio signal
          outall    aSig                ; send filtered audio to output
          endin

          instr     3
aSig      pinkish   0.5                 ; input signal is pinkish
kbw       expon     10000, p3, 8        ; contracting bandwidth
aSig      reson     aSig, 5000, kbw, 2  ; filter audio signal
          outall    aSig                ; send filtered audio to output
          endin

          instr     4
aSig      pinkish   0.5                 ; input signal is pinkish
kbw       expon     10000, p3, 8        ; contracting bandwidth
aSig      butbp     aSig, 5000, kbw     ; filter audio signal
          outall    aSig                ; send filtered audio to output
          endin
</CsInstruments>
<CsScore>
i 1 0  3  ; reson - cutoff frequency rising
i 2 4  3  ; butbp - cutoff frequency rising
i 3 8  6  ; reson - bandwidth increasing
i 4 15 6  ; butbp - bandwidth increasing
e
</CsScore>
</CsoundSynthesizer>
