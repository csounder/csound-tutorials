<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c14-modern.csd: A Loop and a Long Line
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1
loop:
  timout 0, 1, play
  reinit loop
play:
  Freq1:k = expseg:k(400, 1, 600)
  Tone1:a = oscil3:a(0.2, Freq1, gSine)
  rireturn  // end of the time loop
  Freq2:k = expseg:k(400, p3, 600)
  Tone2:a = poscil:a(0.2, Freq2, gSine)

  outs (Tone1 + Tone2) * 2.1, (Tone1 + Tone2) * 2.1
endin
</CsInstruments>
<CsScore>
i 1 0 3
i 1 4 5
</CsScore>
</CsoundSynthesizer>
