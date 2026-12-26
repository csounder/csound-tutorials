<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-random-gate.csd: A Voice with Holes
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
giOff     init      0                           ; value to offset soundfile

          instr     trig
; random durations will be divided in half in instr 1
; if KDur = 1 second, sfile plays for .5 seconds
; then there is silence for .5 seconds
kDur      init      2
kTrig     metro     1/kDur
kMin      =         .125                        ; min. duration in seconds
kMax      =         1                           ; Maximum duration
kDur      =         trandom(kTrig, kMin, kMax)  ; create random dur each time metro triggers
          schedkwhen kTrig, 0, 2, 1, 0, kDur
          endin

          instr     1
iDur      =         p3 / 2                      ; divide random durations in half
iAmp      =         .8
aEnv      =         linseg:a(0, .003, iAmp, iDur - .007, iAmp, .003, 0)
aSig      diskin    "sp_adrien.aif", 1, giOff, 1
          outs      aSig * aEnv, aSig * aEnv
giOff     +=        iDur
          endin
</CsInstruments>
<CsScore>
i "trig" 0 16
</CsScore>
</CsoundSynthesizer>
