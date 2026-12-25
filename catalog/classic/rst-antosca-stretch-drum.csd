<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-antosca-stretch-drum.csd: Stretch Drum
; Steve Antosca. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; STRETCH DRUM.ORC

garvbsig  init      0                   ; global audio reverb signal initialization

          instr     50                  ; stretch drum

asig      pluck     .183, 100, 30, 0, 4, .5, 4 ; Karplus-Strong drum algorithm
          outs      asig, asig          ; left & right output of direct audio
garvbsig  =         garvbsig + asig     ; add audio to audio receiver prior to pan
          endin

          instr     99                  ; global reverb instrument

irvbtime  =         p4                  ; seconds for signal to decay 60 dB

asig2     reverb    garvbsig, irvbtime  ; put global sig into reverb
          outs1     asig2               ; output reverb signal left
          outs2     asig2               ; output reverb signal right
garvbsig  =         0                   ; reinitialize
          endin
</CsInstruments>
<CsScore>
; STRETCH DRUM.SCO

; f1 0 1024 10 1 ;sine wave

; p1 p2 p3 p4
; instr strt dur rvbtime
i 99    0    16  6

i 50 0 10
</CsScore>
</CsoundSynthesizer>
