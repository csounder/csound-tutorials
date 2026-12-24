<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c16-modern.csd: Glides of Random Length
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1
loop:
  dur:i = random:i(0.5, 3)  // new value between 0.5 and 3 seconds each time
  timout 0, dur, play
  reinit loop
play:
  Freq:k = expseg:k(400, dur, 600)
  aTone:a = poscil:a(0.2, Freq, gSine)
  outs aTone * 4.2, aTone * 4.2
endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
