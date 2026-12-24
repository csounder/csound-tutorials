<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-flute-keys-modern.csd: A Flute on the Keyboard
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // 0 .5 0 .3

instr 1
  dur:i = 3

  flute1:a init 0
  // ......... Get a note from the MIDI instrument
  frq1:i = cpsmidinn(p4)        // the note's frequency
  frq:i = frq1 / 1.15           // correct the pitch 1.122
  amp:i = 10000 * p5 / 127      // the note's amplitude scaled to a value between 0 and 10000

  // ......... EG
  att:i = 0.001                 // attack duration
  dec:i = 0.1                   // decay duration
  slev:i = amp                  // make the sustain level of "kenv" the same as iamp
  rel:i = 0.1                   // duration of release phase
  env:k = madsr:k(att, dec, slev, rel)

  // ......... Main Oscilator
  // .......... air flow
  env1:k = linseg:k(0, 0.05, 1.1, 0.1, 0.98, (dur - 0.15), 0.95)
  env2:k = linseg:k(1, (dur - 0.01), 1, 0.01, 0)
  flow1:a = rand:a(env1)
  sum1:a = (flow1 * 0.0356) + env1
  sum2:a = sum1 + (flute1 * 0.4)

  // .......... embouchure
  ax:a delayr (1 / frq) * 0.25  // delay the signal asum2 by (1/ifrq)*.25
  // this opcode must be paired with a delayw
  // ax becomes the delayed version of asum2
  delayw sum2
  poly:a = ax - (ax * ax * ax)  // this is the "distortion"
  // in the flow chart version (see Virtual Sound p. 104)
  sum3:a = poly + (flute1 * 0.4)
  value:a = tone(sum3, 8 * frq)

  // .......... tube
  flute1 delayr (1 / frq) * 0.75
  delayw value

  // .......... Output
  myinstr:a = value * amp * env2

  // ......... Output
  scl:a = myinstr * 0.6         // scale the amplitude so it does not distort
  aout:a = clip(scl, 0, 32000)  // clip anything over 32000 to be sure nothing is out of range
  outall aout / 14895
endin

// Flute based on Perry Cook found in Virtual Sound p. 105
</CsInstruments>
<CsScore>
// i# str dur

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
