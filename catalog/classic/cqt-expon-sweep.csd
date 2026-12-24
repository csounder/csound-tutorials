<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-expon-sweep.csd: First Steps: One Opcode Feeds Another
; Alex Hofmann. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kFreq     line      100, 5, 1000        ; 'line' generates a linear ramp, from 100-1000 Hz, taking 5 seconds
aOut      oscili    0.2, kFreq, 1       ; an oscillator whose frequency is taken from the value produced by 'line'

          outs      aOut*4.2, aOut*4.2  ; send the oscillator's audio to the audio output
          endin

          instr     2
kFreq     expon     100, 5, 1000        ; the 'expon' exponential curve is more useful when working with frequencies
aOut      oscili    0.2, kFreq, 1

          outs      aOut*4.2, aOut*4.2
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; the basic sine waveform for the oscillator is generated here
i 1 0 5
i 2 5 5  ; the exponential curve goes more even thought the octaves
e
</CsScore>
</CsoundSynthesizer>
