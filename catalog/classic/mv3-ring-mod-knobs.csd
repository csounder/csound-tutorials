<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-ring-mod-knobs.csd: Ring Modulation with Three Knobs
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.7.1_Ring modulation

gk1       init      0            ; Play
gk2       init      0            ; Stop
gk3       init      0            ; Exit

; flbox value for FLslider

gkamp     init      .1           ; Amplitude, 0 to .6
gkfreq1   init      10           ; freq modulation, 1 to 1000
gkfreq2   init      440          ; freq port, 20 to 2000

          instr     1

kamp      portk     gkamp, 0.01  ; elimina rumore durante la transizione
amod      poscil    kamp, gkfreq1, 1
aport     poscil    amod, gkfreq2, 1
          outall    aport*8.5

          endin

          instr     2
          exitnow
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 1 0 10
</CsScore>
</CsoundSynthesizer>
