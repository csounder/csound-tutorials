<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1901-modern.csd: Band-Limited Sawtooth
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 65537, 10, 1)  // sine wave

instr 1                             // band-limited sawtooth wave
  amp:i = 0.35                      // intended max. amplitude
  env:k = linen:k(1, 0.2, p3, 0.2)  // volume envelope
  freq:k = cpspch(p4)
  bound:i = sr / 4                  // set it to SR/2 for true bl square wave
  pulse:a = buzz(1, freq, bound / freq, 1)
  sawdc:a = integ:a(pulse)
  saw:a = sawdc - 0.5
  outall saw * amp * env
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
