<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-phasor-violin-modern.csd: rst-phasor-violin
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// A Violin with Thirty Resonances
// made for this library by Dr.B & Dr.C, December 2026
// with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter
// Mathews played an electric violin, and gave it a body made of many sharp resonances.
// Here a bowed sawtooth goes through thirty of them. Vibrato makes them speak.

seed 0
gRes@global:i = ftgen(1, 0, -30, -2, 196, 243, 290, 341, 389, 440, 487, 551, 610, 677, 748, 829, 911, 1013, 1122, 1240, 1377, 1523, 1684, 1865, 2063, 2284, 2527, 2795, 3094, 3422, 3790, 4190, 4639, 5130)

opcode Body(ain:a, dec:k, size:k, bri:k, ik:i):(a, a) // one resonance, and then the next
  res:i = tab_i(ik, gRes)
  aout:a = mvmfilter(ain, res / size, dec)
  aout *= pow(res / 700, bri) * (ik % 2 == 0 ? 1 : -1)
  aL:a, aR:a pan2 aout, 0.5 + 0.35 * sin(ik * 1.9)
  if ik < 29 then
  aL2:a, aR2:a Body ain, dec, size, bri, ik + 1
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4        // Pitch
  amp:i = p5        // Loudness
  dec:k init 0.008  // How sharp the resonances are, .0005 to .1
  size:k init 1     // Size of the body, .4 to 3
  bri:k init 0.2    // Brightness, -1 to 1.2
  vib:k init 7      // Vibrato, 0 to 30
  bow:k init 0.15   // Bow noise, 0 to 1
  dep:k = linseg:k(0, 0.4, 0, 0.5, 1)
  kvibr:k = poscil:k(vib * dep, 5.6 + jspline:k(0.5, 1, 3))
  kvibr += jspline:k(5, 2, 6)
  saw:a = vco2(0.3, cps * cent(kvibr))
  saw += pinkish(0.12) * bow
  saw = butterhp(saw, 150)
  press:k = linsegr:k(0, 0.09, 1, 0.25, 0)
  aL:a, aR:a Body saw * a(press) * 0.02, dec, size, bri, 0
  aL += saw * a(press) * 0.15
  aR += saw * a(press) * 0.15
  outs aL * amp * 1.3, aR * amp * 1.3
endin
</CsInstruments>
<CsScore>
i 1 0  1.9 196    .6
i 1 2  .9  293.66 .6
i 1 3  .9  349.23 .6
i 1 4  2.9 440    .8
i 1 7  .9  392    .7
i 1 8  .9  349.23 .6
i 1 9  .9  329.63 .6
i 1 10 4   293.66 .7
e
</CsScore>
</CsoundSynthesizer>
