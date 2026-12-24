<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-scanhammer-modern.csd: A Hammer for Scanned Synthesis
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel 2021

instr 1

  nitial:i = ftgen(1, 0, p5, 10, 1)             // initial position = sine wave
  mass:i = ftgen(2, 0, p5, -7, 0.1, p5, 1)      // masses
  stiff:i = ftgen(3, 0, p5, -7, 0, p5 * 0.3, 0.8 * p5, p5 * 0.7, 0) // stiffness
  damp:i = ftgen(4, 0, p5, -7, 1, p5, 1)        // damping
  velo:i = ftgen(5, 0, p5, -7, 0, p5, 0.5)      // initial velocity

  amp:i = 0.20
  pch:i = cpsmidinn(p4)
  scanhammer 1, 1, 0, p6                        // scale initial position wave
  sig3:a = scantable(amp, pch, 1, 2, 3, 4, 5)   // set ftables in motion
  sig:a = foscili(amp, pch, 1.414, 0.03, 1, 1)  // but use FM sound, with slow vibrato
  sig = butlp(sig, 2000)                        // lowpass filter
  sig = dcblock(sig)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
s  // note size hit
i 1 0  10 50 128 2  // hit very hard
i 1 11 10 50 .   1  // hit normally
i 1 22 10 50 .   .3  // hit soft
</CsScore>
</CsoundSynthesizer>
