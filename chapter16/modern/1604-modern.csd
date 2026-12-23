<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1604-modern.csd: An Enhanced FM Bell with a Strike
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 8192, 10, 1)  // sine
Loudness@global:i   = ftgen(2, 0, 1024, 5, 1, 1024, .01)  // amplitude envelope
Brightness@global:i = ftgen(3, 0, 1024, 5, 1, 1024, .001)  // index envelope

instr 1604                                   // enhanced FM bell with a noise burst
  pitch:i = cpsoct(p5)
  carrier:i = pitch * 5
  modulator:i = pitch * 7
  env:a = oscili(p4, 1 / p3, Loudness)
  index:a = oscili(10, 1 / p3, Brightness)

  // a little noise in the modulator roughens the tone
  mod:a = oscili(index * modulator + rand:a(100), modulator, Sine)
  bell:a = oscili(env, carrier + mod, Sine)

  // a tenth of a second of noise near 5000 Hz is the clapper
  strike:a = init(0)
  if timeinsts() < 0.1 then
    noise:a = rand(linseg:k(p4, 0.05, p4, 0.05, 0))
    strike = balance(butterbp(noise, 5000, 100), noise)
  else
    strike = 0
  endif
  outall(bell + strike + nreverb(bell, 2, 0.1))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   oct
i 1604  0     15   0.12  5.09
</CsScore>
</CsoundSynthesizer>
