<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-udo-delay.csd: A Feedback Delay as an Opcode of Your Own
; Alex Hofmann. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Feedback Delay which forces the instrument stay active as long as the delay plays
          opcode    MyFeedbackDelay, a, akki               ; a= one audio output / akki= one audioinput, two k-rate inputs, one i-rate
ain, kDryWet, kDelTime, iFeedback xin                      ; Inputs: Audio-In, DryWet-Mix(0-1), Delay-Time(sec), Feedback-Amount (0-0.95)
iFeedback =         (iFeedback > 0.95 ? 0.95 : iFeedback)  ; limiting Feedback maximum to 0.95
aDelay    delayr    1                                      ; a delayline, with 1 second maximum delay-time is initialised
aWet      deltapi   kDelTime                               ; data at a flexible position is read from the delayline
          delayw    ain+(aWet*iFeedback)
          xout      1-kDryWet * ain + (kDryWet * aWet)     ; the amount of pure-signal and delayed-signal
iNumberOfDelays =         (log(0.0004) / log(iFeedback))   ; number of repeats louder than 0.0004
          xtratim   p7*iNumberOfDelays                     ; forces the instrument to wait for X Delays
          endop

          instr     1                                      ; Sine Instrument
icps      =         p4
iamp      =         p5
aSrc      oscili    iamp, icps, 1
aEnv      madsr     0.01, 0.1, 0.0, 0.01                   ; percussive envelope
aDelayed  init      0.0
kDryWet   =         p6
kDelTime  =         p7
iFeedback =         p8
aDelayed  MyFeedbackDelay aSrc*aEnv, kDryWet, kDelTime, iFeedback
          outs      aDelayed*.17, aDelayed*.17
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
; nr st dur freq amp d/w d-time Fdbk
i 1  0  1   400  0.5 0.5 0.2    0.5
i 1  2  1   600  0.6 0.8 0.1    0.8
i 1  3  1   1200 0.3 0.2 0.6    0.3
i 1  4  1   800  0.3 0.2 0.4    0.8
i 1  4  1   400  0.3 0.2 0.6    0.8
i 1  6  1   300  0.3 0.2 0.5    0.9
e
</CsScore>
</CsoundSynthesizer>
