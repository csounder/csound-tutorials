<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-violin-morphs-into-voice.csd: From a Violin to a Voice
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Morph, a, aakk
as1, as2, ka, kf xin
isiz      =         2048
ihop      =         isiz/8
fs1       pvsanal   as1, isiz, ihop, isiz, 1
fs2       pvsanal   as2, isiz, ihop, isiz, 1
fsm       pvsmorph  fs1, fs2, ka, kf
          xout      pvsynth(fsm)
          endop

          instr     1
a1        diskin2   "violin.aif", p4, 0, 1
a2        =         diskin2:a("fox.wav", 1, 0, 1)
ka        linseg    0, p3*.2, 0, p3*.6, 1, p3*.2, 1
amor      Morph     a1, a2, ka, ka
          outall    (linenr:a(amor, .02, .2, .01))*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 11 1
e
</CsScore>
</CsoundSynthesizer>
