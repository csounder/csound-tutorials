<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-midi-moog.csd: Moog Voice for the Keyboard
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kcps      =         cpsmidinn(p4)
iamp      =         0dbfs*p5/127
kcf       init      3                  ; Cutoff, in multiples of the note, 1 to 9
asaw      vco2      iamp, kcps, 10
kenv      linenr    kcps, .1, .1, .01  ; the filter opens and closes with this
afil      moogladder asaw, kcf*(kcps+kenv), .7
          outall    (linenr(afil, .01, .1, .01))*.7
          endin
</CsInstruments>
<CsScore>
i 1 0.0 0.38 48 100
i 1 0.4 0.38 60 80
i 1 0.8 0.38 55 90
i 1 1.2 0.38 58 80
i 1 1.6 0.38 48 100
i 1 2.0 0.38 63 90
i 1 2.4 0.38 60 80
i 1 2.8 0.38 55 90
i 1 3.2 0.38 46 100
i 1 3.6 0.38 58 80
i 1 4.0 0.38 53 90
i 1 4.4 0.38 62 80
i 1 4.8 2.4  48 100
i 1 4.8 2.4  55 90
i 1 4.8 2.4  63 90
e
</CsScore>
</CsoundSynthesizer>
