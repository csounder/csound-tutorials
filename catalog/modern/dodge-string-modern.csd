<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-string-modern.csd: Schottstaedt FM Strings
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// Schottstaedt FM String Instrument from Dodge
// p4 = amp p5 = pch p6 = rise p7 = dec p8 = vibdel p9 = vibwth p10 = vibrte

instr 1
  amp:i = p4
  ifc:i = cpspch(p5)                       // S = fc +- ifm1 +- kfm2 +- lfm3
  fm1:i = ifc
  fm2:i = ifc * 3
  fm3:i = ifc * 4
  ndx1:i = 7.5 / log(ifc)                  // range from ca 2 to 1
  ndx2:i = 15 / sqrt(ifc)                  // range from ca 2.6 to .5
  ndx3:i = 1.25 / sqrt(ifc)                // range from ca .2 to .038
  vib:k init 0

  timout 0, p8, transient                  // delays vibrato for p8 seconds
  vbctl:k = linen:k(1, 0.5, p3 - p8, 0.1)  // vibrato control envelope
  krnd:k = randi:k(0.0075, 15)             // random deviation in vib width
  vib = oscili:k(vbctl * p9 + krnd, p10 * vbctl, 1) // vibrato generator

transient:
  timout 0.2, p3, resume                   // execute for .2 secs only
  trans:k = linseg:k(1, 0.2, 0, 1, 0)      // transient envelope
  anoise:a = randi:a(trans, 0.2 * ifc)     // noise...
  ttack:a = oscil:a(anoise, 2000, 1)       // ...centered around 2khz

resume:
  mod1:a = oscili:a(fm1 * (ndx1 + trans), fm1, 1)
  mod2:a = oscili:a(fm2 * (ndx2 + trans), fm2, 1)
  mod3:a = oscili:a(fm3 * (ndx3 + trans), fm3, 1)
  sig:a = oscili:a(amp, (ifc + mod1 + mod2 + mod3) * (1 + vib), 1)
  sig = linen:a(sig + ttack, p6, p3, p7)
  outall sig / 32768

endin
</CsInstruments>
<CsScore>
// Test Score for Schottstaedt String
//parms: start dur amp   pch   rise dec vibdel vibwth vibrate
i 1      0     2   15000 5.00  .2   .2  .75    .03    5.5
i 1      +     .   .     6.00
i 1      +     .   .     7.00
i 1      +     .   .     8.00
i 1      +     .   .     9.00
i 1      +     .   .     10.00
e
</CsScore>
</CsoundSynthesizer>
