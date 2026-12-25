<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-ladder-random.csd: Random Notes through a Moog Ladder
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.10_Moogladder

gk1       init      0                    ; Play
gk2       init      0                    ; Stop
gk3       init      0                    ; Exit

; flbox value for FLslider

gkfreq    init      10000                ; Moog filter freq, 20 to 20000
gkreso    init      .5                   ; Resonance, .1 to .95
gkamp     init      .1                   ; Amplitude, 0 to 1

          instr     1

k1        randomh   60, 1000, 6          ; genera melodia random
a1        vco2      gkamp, k1, 0         ; oscillatore Vco sawtooth
afilt     moogladder a1, gkfreq, gkreso  ; filtro moog
          outall    afilt*15

          endin

          instr     2
          exitnow
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
