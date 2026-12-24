<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vco-modern.csd: Analog Oscillator, First Version
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // a sine wave.

instr 1

  amp:k = 0.4
  cps:k = cpspch(p4)
  wave:i = p5     // Select the wave form
  kpw:k init 0.5  // Set the pulse-width/saw-ramp character.
  ifn:i = 1
  sig:a = vco(amp, cps, wave, kpw, ifn)
  outs sig * 0.76, sig * 0.76
endin
</CsInstruments>
<CsScore>
// pitch-class waveform
i 1 00 02 05.00 1  // saw
i 1 02 02 05.00 2  // square
i 1 04 02 05.00 3  // tri/saw/ramp

i 1 06 02 07.00 1
i 1 08 02 07.00 2
i 1 10 02 07.00 3

i 1 12 02 09.00 1
i 1 14 02 09.00 2
i 1 16 02 09.00 3

i 1 18 02 11.00 1
i 1 20 02 11.00 2
i 1 22 02 11.00 3
e
</CsScore>
</CsoundSynthesizer>
