<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-keyi-metal.csd: Marbles of Memory: Metal
; Keyi Ding. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; iamp ampmidi 1; midi amp
; ipitch cpsmidi; midi pitch

gisine    ftgen     0, 0, 4096, 10, 1    ; inpulsewave
          seed      0
          alwayson  "trigger_notes"
          alwayson  "spatialise"
          alwayson  "reverb"
          instr     1999                 ; the end
          event_i   "e", 0, 45
          endin

          instr     trigger_notes
gamixL    init      0
gamixR    init      0
gasendL   init      0
gasendR   init      0
gamixL    init      0
gamixR    init      0

krate     rspline   0.1, 6, 0.1, 5
ktrig     metro     krate                ; metro trigger notes
koct      rspline   2.3, 9.5, 0.1, 1     ; random spline curve for octave
kcps      =         cpsoct(koct)         ; convert octave to cps
kwgoct1   rspline   6, 9, 0.05, 1        ; random octave
kamp      rand      0.5                  ; random amp
kpan      rspline   0, 1, 0.1, 0.5       ; panning
kdur      rspline   1, 10, 1, 10
          schedkwhennamed ktrig, 0, 0, "wguide1_note", 0, kdur, kcps, kwgoct1, kamp, kpan
          endin

          instr     wguide1_note
aptr      line      0, 1/p4, 1           ; pointer read through
awavlet   tablei    aptr, gisine, 1      ; waveguide excite
aplk1     transeg   1+rnd(1), 10, -15, 1
kdmptim   randomh   0.5, 10, 30
kcutoff   expseg    200, p3-i(kdmptim), 20000, i(kdmptim), 2000, 1, 200 ; waveguide cut-off
kfeedback rspline   0.5, 0.95, 0.1, 0.8  ; waveguide feedback

awg1      wguide1   awavlet, cpsoct(p5)*aplk1, kcutoff, kfeedback
awg1      dcblock2  awg1
arel      linseg    0, p3-i(kdmptim), 1, i(kdmptim), 0
awg1      =         awg1 * arel
gasendL   =         gasendL + awg1/0.7
gasendR   =         gasendR + awg1/0.7
aL, aR    pan2      awg1, p7
gamixL    =         gamixL+gasendL
gamixR    =         gamixR+gasendR

          outs      gasendL*.42, gasendR*.42
          endin

          instr     spatialise
adlytim1  rspline   1, 20, 0.1, 0.4
adlytim2  rspline   1, 20, 0.1, 0.4
aL        vdelay    gamixL, adlytim1+50, 100
aR        vdelay    gamixR, adlytim2+50, 100
          outs      aL*.42, aR*.42
gasendL   =         gasendL+aL/5
gasendR   =         gasendR+aR/5
          clear     gamixL, gamixR
          endin

          instr     reverb
aL, aR    freeverb  gasendL, gasendR, 0.6, 0.5
          outs      aL*.42, aR*.42
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
