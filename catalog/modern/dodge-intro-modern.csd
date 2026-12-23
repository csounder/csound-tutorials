<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-intro-modern.csd: The First Instrument
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0)

// intro.o - a simple orchestra with one instrument.  this instrument
// consists of one oscillator with amplitude defined by a linen statement

// p3           =         duration of a note
// p4           =         man amplitude for linen statement
// p5           =         frequency in HZ
// p6           =         attack time in seconds
// p7           =         decay time in seconds

instr 1
  k1:k = linen:k(p4, p6, p3, p7)
  a1:a = oscili:a(k1, p5, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// Intro.s - a simple score using instrument 1 from intro.o

// Waveform for the oscillator - a sine wave

//  start dur amp  freq  attack decay
i 1 1     3.5 .305 263.6 .5     1.5
i 1 2     .   .    349.2 .      .
i 1 3     .   .    392.2 2.0    .1
i 1 4     .   .    523.2 .      .
e
</CsScore>
</CsoundSynthesizer>
