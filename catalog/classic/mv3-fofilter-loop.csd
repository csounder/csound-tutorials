<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-fofilter-loop.csd: A Formant Filter on a Loop
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.11_fofilter.csd

gk1       init      0     ; Play
gk2       init      0     ; Stop
gk3       init      0     ; Exit

; flbox value for FLslider

gkfreq    init      1000  ; filter freq, 100 to 5000
gkris     init      0     ; attack, 0 to .01
gkdec     init      0.1   ; decay, 0.01 to .05

          instr     1

a1        flooper2  .1, 1, 0, 2, 0.005, 1
afilt     fofilter  a1, gkfreq, gkris, gkdec
          outall    afilt*.56

          endin

          instr     2
          exitnow
          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "loop2.wav" 0 0 0

i 1 0 10
</CsScore>
</CsoundSynthesizer>
