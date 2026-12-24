<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05c01.csd: Three Lowpass Filters
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

          instr     1
aSig      vco2      0.5, 150       ; input signal is a sawtooth waveform
kcf       expon     10000, p3, 20  ; descending cutoff frequency
aSig      tone      aSig, kcf      ; filter audio signal
          outall    aSig           ; filtered audio sent to output
          endin

          instr     2
aSig      vco2      0.5, 150       ; input signal is a sawtooth waveform
kcf       expon     10000, p3, 20  ; descending cutoff frequency
aSig      butlp     aSig, kcf      ; filter audio signal
          outall    aSig           ; filtered audio sent to output
          endin

          instr     3
aSig      vco2      0.5, 150       ; input signal is a sawtooth waveform
kcf       expon     10000, p3, 20  ; descending cutoff frequency
aSig      moogladder aSig, kcf, 0.9 ; filter audio signal
          outall    aSig           ; filtered audio sent to output
          endin
</CsInstruments>
<CsScore>
; 3 notes to demonstrate each filter in turn
i 1 0 3  ; tone
i 2 4 3  ; butlp
i 3 8 3  ; moogladder
e
</CsScore>
</CsoundSynthesizer>
