<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-basicfm-modern.csd: Basic FM
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, 1, 512, .001)
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 64, 0, 448, 0)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

// basicfm.orc

// this instrument implements simple frequency modulation to produce time-varying spectra.

instr 1

  // p4      =         carrier frequency
  // p5      =         amplitude
  // p6      =         FM factor
  // p7

  i1:i = 1 / p3                   // one cycle per duration of note
  i2:i = cpspch(p4)               // converts pchclass notation to Hz
  i3:i = i2 * p6                  // i3 is the modulating frequency
  i4:i = i3 * p7                  // i4 is the maximum frequency deviation

  mpenv:a = oscil:a(p5, i1, 1)    // amplitude envelope for the carrier
  mpdev:a = oscil:a(i4, i1, 1)    // envelope applied to frequency deviation
  mod:a = oscili:a(mpdev, i3, 3)  // modulating oscillator
  sig:a = oscili:a(mpenv, i2 + mod, 3) // carrier oscillator
  outall sig
endin
</CsInstruments>
<CsScore>
// basicfm.s

// exponentially decaying amplitude envelope for carrier signal

// amplitude envelope for frequency modulation

// waveform of carrier signal

//        start   dur     carrier_freq    amp     fm_factor       mod_index
i 1 1 5 7.06 .763 1     4
i 1 7 5 7.06 .    1.414 4
e
</CsScore>
</CsoundSynthesizer>
