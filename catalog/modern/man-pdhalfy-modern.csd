<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pdhalfy-modern.csd: Phase Distortion, the Other Axis
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)  // sine
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1, 270)  // inverted cosine

instr 5

  dur:i = p3
  amp:i = p4
  freq:i = p5
  amtinit:i = p6  // initial amount of phase distortion
  att:i = p7      // attack time
  suslvl:i = p8   // sustain amplitude
  distdec:i = p9  // time for distortion amount to reach zero
  itable:i = p10

  dec:i = distdec - att
  rel:i = 0.05
  sus:i = dur - (distdec + rel)

  env:a = linseg:a(0, att, 1.0, dec, suslvl, sus, suslvl, rel, 0, 0, 0)
  amount:k = linseg:k(-amtinit, distdec, 0.0, dur - distdec, 0.0)
  osc:a = phasor:a(freq)
  apd:a = pdhalfy(osc, amount)
  aout:a = tablei:a(apd, itable, 1)

  outs env * aout * amp, env * aout * amp
endin
</CsInstruments>
<CsScore>
// descending "just blues" scale

// pdhalfy with cosine table
t 0 100
i 5 0 .333 .6 512    1.0 .02 0.5 .12 3
i . + .    .  448    <
i . + .    .  384    <
i . + .    .  358.4  <
i . + .    .  341.33 <
i . + .    .  298.67 <
i . + 2    .  256    0.5
s

// pdhalfy with sine table
t 0 100
i 5 0 .333 .6 512    1.0 .001 0.1 .07 1
i . + .    .  448    <
i . + .    .  384    <
i . + .    .  358.4  <
i . + .    .  341.33 <
i . + .    .  298.67 <
i . + 2    .  256    0.5
e
</CsScore>
</CsoundSynthesizer>
