<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-fog.csd: A Drum Loop in Fog
; Gadi Sassoon. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1414
a3        linseg    0, p3*.01, 1, p3*9, 1, p3*.03, 0
i1        =         sr/ftlen(1.7)  ; speed factor (relative to sr and table length)
a2        phasor    i1*p5          ; phase input for speed
a1        fog       .458, 200, p4*2, a2*.2, 0.1, 0.5, .01, .01, .0, 2, 1, 2, p3, 0, 1
          outall    a1*a3
          endin
</CsInstruments>
<CsScore>
f 1 0 2097152 1 "eisenberg phrazett.aif" 0 4 1

f 2 0 1024 19 .5 .5 270 .5

;    start   dur xptch   xspd

i 1414 0 20 1 1
</CsScore>
</CsoundSynthesizer>
