<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-02e02.csd: A Tone That Wanders
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Joachim Heintz

          seed      0                              ; each time different seed for random
giSine    ftgen     0, 0, 2^10, 10, 1              ; a sine wave

          instr     1
kFreq     randomi   400, 800, 1                    ; random frequency
aSig      poscil    .2, kFreq, giSine              ; sine with this frequency
kPan      randomi   0, 1, 1                        ; random panning
aL, aR    pan2      aSig, kPan                     ; stereo output signal
          outs      aL*4.3, aR*4.3                 ; live output
          fout      "live_record.wav", 18, aL, aR  ; write to soundfile
          endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
