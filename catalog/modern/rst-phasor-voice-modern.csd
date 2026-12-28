<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-phasor-voice-modern.csd: A Voice Rings a Chord
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// A Voice Rings a Chord
// made for this library by Dr.B & Dr.C, December 2026
// with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter
// The voice says a line from Hamlet, and twelve strings that nobody touches answer it.

seed 0
gVoice@global:i = ftgen(1, 0, 0, 1, "hamlet.aif", 0, 0, 1)
giChord@global:i[] = fillarray:i(1, 1.498, 2, 2.378, 2.997, 4, 4.757, 5.993, 8, 9.514, 11.986, 16)

opcode Strings(ain:a, cps:k, dec:k, bri:k, ik:i):(a, a) // one string, and then the next
  aout:a = mvmfilter(ain, cps * giChord[ik], dec)
  aout *= pow(giChord[ik], bri - 1)
  aL:a, aR:a pan2 aout, 0.5 + 0.42 * cos(ik * 1.7)
  if ik < 11 then
  aL2:a, aR2:a Strings ain, cps, dec, bri, ik + 1
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4       // Pitch
  amp:i = p5       // Loudness
  istart:i = p6    // Where the voice begins in seconds, 0 to 18
  dec:k init 1.2   // How long the strings ring, .01 to 10
  bri:k init 0.7   // Brightness, 0 to 1.5
  mix:k init 0.25  // The voice itself, 0 to 1
  speed:k init 1   // Speed of the voice, .25 to 2
  aphs:a = phasor:a(speed * sr / ftlen(gVoice), istart * sr / ftlen(gVoice))
  voi:a = table3:a(aphs, gVoice, 1)
  aL:a, aR:a Strings voi * 0.004, cps, port(dec, 0.1, i(dec)), bri, 0
  env:a = linsegr:a(0, 0.02, 1, 1.5, 0)
  outs ((aL + voi * mix * 0.5) * env * amp) * 0.79, ((aR + voi * mix * 0.5) * env * amp) * 0.79
endin
</CsInstruments>
<CsScore>
i 1 0  7 110    .8 0
i 1 7  5 87.31  .8 5.4
i 1 12 7 130.81 .8 9
e
</CsScore>
</CsoundSynthesizer>
