<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2010-modern.csd: An IIR Filter from Scratch
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Impulse@global:i = ftgen(1, 0, 8, 2, 0, 1, 0, 0, 0, 0, 0, 0)  // an impulse in the second position

// one sample of 1, with nothing but zeros around it
opcode impulse():(a)
  speed:a = linseg(sr / 8, 7 / sr, sr / 8, 1 / sr, 0, 1, 0)     // read the table once, and then stop
  xout(oscil:a(1, speed, Impulse))
endop

instr 2010                                   // IIR filter
  setksmps(1)                                // the output of one sample is needed for the next
  click:a = impulse()
  last:a = init(0)
  before:a = init(0)
  response:a = click - 0.5 * last - 0.5 * before
  before = last
  last = response
  outall(response * 0.9)
  display(response, p3)                      // the impulse response
  dispfft(response, p3, 4096, 0, 1)          // the frequency response
endin
</CsInstruments>
<CsScore>
// 2^13 (8192) SAMPLES
//ins   strt  dur
i 2010  0     .185759637
</CsScore>
</CsoundSynthesizer>
