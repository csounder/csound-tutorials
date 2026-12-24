<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-metro-dust.csd: Metro against Dust
; Andrea Strappa. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

          instr     1  ; with metro
iciao     =         p4
knum1     linseg    p5, p3, p6
knum2     linseg    p7, p3, p8
knot      random    knum1, knum2

ktrig     metro     2
          if ktrig = 1 then
          event     "i", 3, 0, .5, knot
          endif

          endin

          instr     2  ; with dust
iciao     =         p4
knum1     linseg    p5, p3, p6
knum2     linseg    p7, p3, p8
knot      random    knum1, knum2

ktrig     dust      1, 2
          if ktrig > .001 then
          event     "i", 3, 0, .5, knot
          endif

          endin

          instr     3
inot      =         p4
kenv      linenr    .3, p3*.5, p3*.5, .01
aSig      vco2      kenv, cpsmidinn(inot)
          outall    aSig
          endin
</CsInstruments>
<CsScore>
i 1 0  10 0 84 96 72 84  ; metro
i 2 10 10 0 84 96 72 84  ; dust
</CsScore>
</CsoundSynthesizer>
