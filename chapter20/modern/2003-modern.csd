<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2003-modern.csd: One Impulse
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

instr 2003                                   // single impulse
  click:a = impulse()
  outall(click * 0.98)
  display(click, p3)                         // the impulse
  dispfft(click, p3, 4096, 0, 1)             // and its spectrum
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2003  0     .2
</CsScore>
</CsoundSynthesizer>
