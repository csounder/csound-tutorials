<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c15-modern.csd: Five Glides, However Long the Note
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1
loop:
  timout 0, p3 / 5, play
  reinit loop
play:
  Freq:k = expseg:k(400, p3 / 5, 600)
  aTone:a = poscil:a(0.2, Freq, gSine)
  outs aTone * 4.3, aTone * 4.3
endin
</CsInstruments>
<CsScore>
i 1 0 3
i 1 4 5
</CsScore>
</CsoundSynthesizer>
