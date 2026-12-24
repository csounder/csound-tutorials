<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hist-mit-env-lp.csd: Seven Endings for One Envelope
; MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ksig      envlpx    .854, .1, 1, .1, 1, .5, .05, p4
asig      oscil     ksig, 440, 2
          display   ksig, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 1025 7 0 100 2 200 3 100 5 200 6 100 8 200 9 1025 10
f 2 0 4096 10 1
i 1 0 1 0
i 1 1 1 .5
i 1 2 1 -.5
i 1 3 1 .9
i 1 4 1 -.9
i 1 5 1 .95
i 1 6 1 -.95
e
</CsScore>
</CsoundSynthesizer>
