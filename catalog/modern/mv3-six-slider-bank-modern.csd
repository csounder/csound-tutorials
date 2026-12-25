<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-six-slider-bank-modern.csd: Morph between Two Chords of Filters
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 10, 1)

// ;Create a table of MIDI pitch numbers
// ;Those MIDI pitches become the center fequency of bandpass filters
gpitchtable@global:i = ftgen(44, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)
gmorph1@global:i = ftgen(4, 0, 8, -2, 60, 65, 70, 75, 80, 85, 90, 95)
gmorph2@global:i = ftgen(5, 0, 8, -2, 60, 64, 67, 71, 74, 79, 84, 88)
gftfn@global:i = ftgen(9, 0, 2, -2, gmorph1, gmorph2)

instr 1

  ain:a = pinkish(0.8)
  ftndx:k init 0  // morph
  ftmorf ftndx, gftfn, gpitchtable

  cf1:k = table:k(0, gpitchtable)
  a1:a = reson(ain, cpsmidinn(cf1), 15)

  cf2:k = table:k(1, gpitchtable)
  a2:a = reson(ain, cpsmidinn(cf2), 15)

  cf3:k = table:k(2, gpitchtable)
  a3:a = reson(ain, cpsmidinn(cf3), 15)

  cf4:k = table:k(3, gpitchtable)
  a4:a = reson(ain, cpsmidinn(cf4), 15)

  cf5:k = table:k(4, gpitchtable)
  a5:a = reson(ain, cpsmidinn(cf5), 15)

  cf6:k = table:k(5, gpitchtable)
  a6:a = reson(ain, cpsmidinn(cf6), 15)

  res:a = a1 + a2 + a3 + a4 + a5 + a6
  sig:a = balance(res, ain)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
