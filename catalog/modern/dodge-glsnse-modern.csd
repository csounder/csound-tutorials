<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-glsnse-modern.csd: Gliding Noise
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0)

// glsnse.o
// csound code for random ring modulating instrument described in section
// 3.11b and figure. 3.25 of "computer music" - dodge

instr 1

  // p3           =         dur
  // p4           =         pitch
  // p5           =         amp
  // p6           =         bw%
  // p7           =         gliss interval (in octave.point.decimal notation)

  ifreq:i = cpspch(p4)  // convert pitch to HZ
  band:i = p6 * ifreq   // bandwidth as a percentage of starting frequency
  oct:i = octpch(p4)    // convert pitch to octave.point.decimal notation
  igliss:i = p7         // gliss interval in octave notation

  amp:a = randi:a(p5, band)
  env:a = linen:a(amp, 0.01, p3, 0.05)
  agliss:a = linseg:a(0, p3, igliss)
  afreq:a = cpsoct(oct + agliss)

  aout:a = oscili:a(env, afreq, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
// GLSNSE.S
// Score for the ring modulating instrument in section 3.11b and figure 3.25 of
// "COMPUTER MUSIC" - DODGE

f 0 11

//        start   dur     pitch   amp     bw%     gliss_interval
i 1 1 4 8.00 .763 .01 .81
i 1 6 4 8.10 .763 .01 -.81
e
</CsScore>
</CsoundSynthesizer>
