<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1905-modern.csd: Band-Limited Ramp and Sawtooth
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 65537, 10, 1)  // sine wave

instr 1                         // band-limited ramp/saw modulation
  amp:i = 0.35                  // intended max. amplitude
  env:k = linen:k(1, 0.2, p3, 0.2) // volume envelope
  freq:k = cpspch(p4)
  freqn:k = freq / sr
  bound:i = sr / 4              // set it to SR/2 for true bl square wave
  ratio:k = line:k(0.01, p3, 0.99)
  corr:k = 2 * freqn / (ratio * (1 - ratio))
  pulse1:a = buzz(1, freq, bound / freq, 1, 0.5)
  temp:a delayr 1 / 20
  pulse2:a = deltapi(ratio / freq)
  delayw pulse1
  vpw:a = pulse1 - pulse2
  pwmdc:a = integ:a(vpw)
  pwm:a = atone(pwmdc, 1)
  pwm = pwm * corr
  rsmdc:a = tone(pwm, 5)        // leaky integrator
  rsm:a = atone(rsmdc, 5)       // this is convenient to remove DC
  outall rsm * amp * env * 628  // 628 is a magic number ;-)
  // depends of ibound
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  pch
i 1    0     1.2  6.00
i 1    1.2   1.2  7.00
i 1    2.4   1.2  8.00
i 1    3.6   1.2  9.00
i 1    4.8   1.2  10.00
</CsScore>
</CsoundSynthesizer>
