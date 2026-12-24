<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-s.csd: Almost Speech
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gimaxamp  =         29.3

          instr     1
; AN EXPERIMENT WITH SPEECH-LIKE SOUND SYNTHESIS

; p3            =         duration
; p4            =         amplitude (1 = full-volume)
; p5            =         pitch (in cps) of driving buzz

ihn       =         int(sr/(2*p5))
          print     ihn

abuzz     buzz      p4 * gimaxamp, p5, ihn, 1           ; IHN = # OF HARMONICS

kform1    linseg    0, p3/3, 0, p3/3, 220, p3/3, 220    ; SWEEP FOR FORMANT 1
kform1    linseg    0, p3/3, 0, p3/3, 940, p3/3, 940    ; SWEEP FOR FORMANT 2
kform1    linseg    0, p3/3, 0, p3/3, 1320, p3/3, 1320  ; SWEEP FOR FORMANT 3

; ALL FILTERS HAVE BANDWIDTH = 150
; AND OUTPUT POWER IS NOT NORMALIZED

afilt1    reson     abuzz, kform1 + 270, 150, 1         ; RESONANT FILTER 1
afilt2    reson     abuzz, - kform1 + 2290, 150, 1      ; RESONANT FILTER 2
afilt3    reson     abuzz, - kform1 + 3020, 150, 1      ; RESONANT FILTER 3

asig      =         (afilt1 + afilt2 + afilt3) / 3
          outall    asig
          endin
</CsInstruments>
<CsScore>
; TEST SCORE FOR SPEECH EXPERIMENTS

; SINE TABLE
f 1 0 8192 10 1

; Instr Time Dur Amp Pitch
i 1     0    3   1   100
i 1     3    3   1   200
e
</CsScore>
</CsoundSynthesizer>
