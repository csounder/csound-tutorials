<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// costello-feedbackfm-modern.csd: Feedback FM
// Sean Costello. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// an unsuccesful attempt at implementing feedback FM, by sean costello.
// (unsuccessful in the sense of not doing what i intended it to do.  it still sounds pretty cool to me.)

instr 1

  osc1:a init 0
  dur1:i = p3           // overall duration of note
  freq1:i = p4          // main frequency
  iamp1:i = p5 * 0.122  // overall amplitude of note
  attack1:i = p6

  // attack of ad-style envelope for overall amplitude.

  iamp2:i = p7          // feedback FM index
  attack2:i = p8

  // attack of ad-style envelope for feedback amplitude.

  // KAMP1 controls overall amplitude of note
  kamp1:k = linseg:k(0.0001, attack1, iamp1, (dur1 - attack1), 0.0001)

  // KAMP2 controls amplitude of feedback
  kamp2:k = linseg:k(0.0001, attack2, iamp2, (dur1 - attack2), 0.0001)

  // i divided IAMP2 by 10, just to get the feedback in a useable range.
  osc1 = oscili:a(kamp1, freq1 + (osc1 * iamp2 * 3277), 1)

  outall osc1 * 6
endin
</CsInstruments>
<CsScore>
// FEEDBACK FM.SCO BY SEAN COSTELLO
// A3 AT DIFFERENT FM INDEX LEVELS.

i 1 0  5 220 1 2 .2  2
i 1 5  5 220 1 2 .7  2
i 1 10 5 220 1 2 1.2 2
i 1 15 5 220 1 2 4   2
i 1 20 5 220 1 2 10  2
</CsScore>
</CsoundSynthesizer>
