<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1810-modern.csd: One Instrument Listens to Another
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

power@global:k = init(0)                     // how loud the first instrument is

instr 1821                                   // FM, which tells the others how loud it is
  index:k = line(3, p3, 0)
  fm:a = foscil(p4, p5, 1, p5 * 1.618, index, Sine)
  sound:a = linen(fm, 0.01 * p3, p3, 0.6 * p3)
  outall(sound)
  power = rms(sound)
endin

instr 1822                                   // pulsed noise, loud when the FM is soft
  pulse:k = oscil(0.5, 8, Sine) + 0.5        // from 0 to 1
  level:k = port(p4 - power, 0.2)            // smooth the curve
  outall(rand:a(1) * pulse * level)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  freq
i 1821  0     3    0.6  125
//ins   strt  dur  amp
i 1822  0     1    0.6
i 1822  +     .    0.6
i 1822  +     .    0.6
</CsScore>
</CsoundSynthesizer>
