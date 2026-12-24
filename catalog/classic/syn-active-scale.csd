<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-active-scale.csd: Voices That Make Room
; Victor Lazzarini. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Victor Lazzarini 2008

          instr     1
kscal     active    1
kamp      port      1/kscal, 0.01
asig      oscili    kamp, p4, 1
kenv      linseg    0, 0.1, 1, p3-0.2, 1, 0.1, 0

          outall    (asig*kenv)*.85
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 1 0 10 440
i 1 1 3  220
i 1 2 5  350
i 1 4 3  700
</CsScore>
</CsoundSynthesizer>
