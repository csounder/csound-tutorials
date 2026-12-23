<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-waves-modern.csd: Comparing Waveforms
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)

// instrument for the waves

// p4            =         freq expressed in octave.point.decimal notation
// p5            =         amp

instr 1
  i1:i = cpsoct(p4)                                   // convert oct.notation to HZ
  a1:a = oscili:a(p5, i1, 1)                          // use oscili for clean sound
  env:a = linseg:a(0, p3 / 2, 1, p3 / 2, 0, 0.01, 0)  // tack on guard points to avoid clicks
  outall env * a1                                     // multiply audio signal by amp envelope
endin
</CsInstruments>
<CsScore>
// SCORE FOR THE WAVES

//  start dur freq amp
i 1 0     3.5 8.00 .305
i 1 .     .   7.99 .
i 1 .     .   8.01 .
i 1 3     4.2 7.51 .
i 1 .     .   7.50 .
i 1 .     .   7.49 .
e
</CsScore>
</CsoundSynthesizer>
