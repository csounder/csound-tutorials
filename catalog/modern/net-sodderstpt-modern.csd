<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-sodderstpt-modern.csd: Morrill's Trumpet
// Steven Sodders. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)
Tab2@global:i = ftgen(2, 0, 257, 08, 0, 100, .8, 78, 1, 78, .8)
Tab3@global:i = ftgen(3, 0, 257, 09, .4, 1, 0)
Tab4@global:i = ftgen(4, 0, 513, 06, -1, 1, -.99, 16, 0, 1, .001, 8, .2, 400, .05, 86, 0)
Tab5@global:i = ftgen(5, 0, 513, 09, .27, 1, 0)

// STEVEN SODDERS           DEXTER MORRILL TRUMPET            tpt.orc
// instrument 1 block
instr 1
  fc1:i = p4                                              // carrier frq
  fc2:i = p6                                              // formant frq
  ifm:i = fc1                                             // carfrq:modfrq 1:1
  amp:i = p5                                              // amplitude
  ratio:i = 1.8 / 2.66
  dur:i = p3

  vibwth:k = envlpx:k(0.006, 0.8, 1, 0.3, 5, 1.7, 0.01, 0.7) // vibwidth=.007
  kport:k = oscil1i(0, 0.03, p3, 4)                       // portdev=.03
  vsig:a = oscil:a(vibwth, 5, 1)                          // vibrate=7CPS
  frqdev:k = randi:k(0.007, 125)                          // randev=.007,frq
  vib:a = (frqdev + 1) * (vsig + 1) * (kport + 1)
  index:k = envlpx:k(2.66 * ifm, 0.08, dur, 0.01, 3, 1.2, 0.7, 0.7) // maxindex = 2.66
  modsig:a = oscil:a(index, ifm * vib, 1)
  fgate:k = envlpx:k(amp * 0.2, 0.03, dur, 0.3, 2, 1, 0.01) // formant gate
  pgate:k = envlpx:k(amp, 0.03, dur, 0.15, 2, 1, 0.01)    // fundamental gate
  form:a = oscili:a(fgate, ((fc2 * vib) + (modsig * ratio)), 1)
  apitch:a = oscili:a(pgate, ((fc1 * vib) + modsig), 1)
  sig:a = apitch + form
  outall sig
endin
</CsInstruments>
<CsScore>
//   DEXTER MORRILL TRUMPET          tpt.sco
// SIMPLE SINE WAVE
// AMPLITUDE ENVELOPE
// INDEX ENVELOPE
// PORTAMENTO ENVELOPE
// VIBRATO WIDTH ENVELOPE
i 1 0.0 1.0 250 .708 1500
i 1 1.5 1.0 500 .708 1500
e
</CsScore>
</CsoundSynthesizer>
