<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2201.csd: Two Slapback Echoes
; Russell Pinkston. From The Csound Book, chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2201                           ; PLUCK WITH ECHOES
kgate     linseg    p4, .1, 0, 1, 0
icps      =         cpspch(p5)                     ; p4=AMP, p5=PITCH
asig      pluck     kgate, icps, icps, 0, 1, 0, 0  ; p6 & p7 = DELAY IN SEC
atap1     delay     asig*.7, p6                    ; MAKE TWO SLAPBACK ECHOES,
atap2     delay     asig*.5, p7                    ; ... EACH ONE SOFTER
          outch     1, asig+atap1, 2, asig+atap2   ; ADD STEREO ECHOES
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  amp  pch   echo1  echo2
i 2201  0     .5   0.6  7.00  .3     .4
i 2201  1     .    .    7.07
i 2201  1.5   .    .    8.04
i 2201  2     .    .    8.10
</CsScore>
</CsoundSynthesizer>
