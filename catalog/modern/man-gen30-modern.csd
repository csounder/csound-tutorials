<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gen30-modern.csd: A Band-Limited Oscillator Bank
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// a simplified example of Istvan Varga

saw:i = ftgen(1, 0, 16384, 7, 1, 16384, -1)               // sawtooth wave
iFM:i = ftgen(3, 0, 4096, 7, 0, 512, 0.25, 512, 1, 512, 0.25, 512, 0, 512, -0.25, 512, -1, 512, -0.25, 512, 0) // FM waveform
iAM:i = ftgen(4, 0, 4096, 5, 1, 4096, 0.01)               // AM waveform
iEQ:i = ftgen(5, 0, 1024, 5, 1, 512, 32, 512, 1)          // FM to EQ
sine:i = ftgen(6, 0, 1024, 10, 1)                         // sine wave

// generate bandlimited sawtooth waves
i0:i = 0
loop1:
maxh:i = sr / (2 * 440.0 * exp(log(2.0) * (i0 - 69) / 12))
i_:i = ftgen(i0 + 10, 0, 4096, -30, 1, 1, maxh)           // use gen 30
i0 = i0 + 1
if (i0 < 127.5) igoto loop1

instr 1

  cps:k = 440.0 * exp(log(2.0) * (p4 - 69) / 12)          // note frequency
  lpmaxf:k = limit:k(p5 * cps, 1000.0, 12000.0)           // lowpass max. frequency

  fmd1:k = 0.03 * cps                                     // FM depth in Hz
  amfr:k = cps * 0.02                                     // AM frequency
  amfr2:k = cps * 0.1

  fnum:k = (10 + 69 + 0.5 + 12 * log(cps / 440.0) / log(2.0)) // table number
  env:a = linseg:a(0, p3 * 0.25, 1, p3 * 0.75, 0)         // amp. envelope

  sig:a = oscbnk(cps, 0.0, fmd1, 0.0, 40, 200, 0.1, 0.2, 0, 0, 144, 0.0, lpmaxf, 0.0, 0.0, 1.5, 1.5, 2, fnum, 3, 0, 5, 5, 5)
  sig = sig * env * 0.03
  outs sig, sig

endin
</CsInstruments>
<CsScore>
s
i 1 0 6 41 10
i 1 0 6 60
i 1 0 6 65
i 1 0 6 69
s
i 1 0 6 41 64
i 1 0 6 60
i 1 0 6 65
i 1 0 6 69

e
</CsScore>
</CsoundSynthesizer>
