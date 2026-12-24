<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-trigexpseg.csd: An Envelope You Can Start Again
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
aEnv      expseg    0.0001, .2, 1, .2, .5, .2, .7, .2, 0.0001
a1        oscili    aEnv, 400
          outs      a1*.85, a1*.85
          endin

          instr     2
kTrig     metro     1
aEnv      trigexpseg kTrig, 0.0001, .2, 1, .2, .5, .2, .7, .2, 0.0001
a1        oscili    aEnv, 400
          outs      a1*.85, a1*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 3 8
</CsScore>
</CsoundSynthesizer>
