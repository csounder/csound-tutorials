<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hist-mit-env-lp-modern.csd: Seven Endings for One Envelope
// MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 7, 0, 100, 2, 200, 3, 100, 5, 200, 6, 100, 8, 200, 9, 1025, 10)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)

instr 1
  ksig:k = envlpx:k(0.854, 0.1, 1, 0.1, 1, 0.5, 0.05, p4)
  asig:a = oscil:a(ksig, 440, 2)
  display ksig, 1
  outall asig
endin
</CsInstruments>
<CsScore>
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
