<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1607-modern.csd: White, Pink, Brown and Blue Noise
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1607                                   // the colors of noise
  white:a = rand(1)
  noise:a = white
  if p5 == 2 then
    noise = pinkish(white, 1)                   // pink: each octave has the same power
  elseif p5 == 3 then
    noise = dcblock2(integ(white))           // brown: add up the white noise, a random walk
  elseif p5 == 4 then
    noise = diff:a(pinkish(white, 1))           // blue: 3 dB per octave upward
  endif
  level:a = a(k(p4))
  outall(balance(noise, level) * linseg:a(0, 0.05, 1, p3 - 0.1, 1, 0.05, 0))
endin
</CsInstruments>
<CsScore>
// WHITE
//ins   strt  dur  rms  color
i 1607  0     2.5  .1   1

// PINK
//ins   strt  dur  rms  color
i 1607  3     2.5  .1   2

// BROWN
//ins   strt  dur  rms  color
i 1607  6     2.5  .1   3

// BLUE
//ins   strt  dur  rms  color
i 1607  9     2.5  .1   4
</CsScore>
</CsoundSynthesizer>
