<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04d10.csd: An Oscillator That Modulates Itself
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1  ; feedback PM
kCarFreq  =         200
kFeedbackAmountEnv linseg    0, 2, 0.2, 0.1, 0.3, 0.8, 0.2, 1.5, 0
aAmpEnv   expseg    .001, 0.001, 1, 0.3, 0.5, 8.5, .001
aPhase    phasor    kCarFreq
aCarrier  init      0  ; init for feedback
aCarrier  tablei    aPhase+(aCarrier*kFeedbackAmountEnv), 1, 1, 0, 1
          outs      (aCarrier*aAmpEnv)*.85, (aCarrier*aAmpEnv)*.85
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; Sine wave for table 1
i 1 0 9
</CsScore>
</CsoundSynthesizer>
