<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-tienote2-modern.csd: Ties without Clicks
// David Kirsh. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32769, 10, 1)

// david kirsh

// ties orchestra with dclic

instr 5
  note:i = cpspch(p4)  // this note's pitch
  dur:i = abs(p3)
  stied:i = tival()

  tigoto tieinit

  begpitch:i = note
  prevpitch:i = note
  goto cont

tieinit:

  begpitch = prevpitch
  prevpitch = note

cont:

  pitchenv:k = linseg:k(begpitch, 0.9, note, abs(p3), note)

  // if this is a tied note, then declick envelope amplitude
  // starts out at '1' (i.e., same as ending value of note
  // we're tying onto).  otherwise, it starts at '0'.
  begdclic:i = (stied == 1 ? 1 : 0)

  // if this note is being held (in anticipation of being tied
  // onto), then declick amplitude ends at '1' (so it
  // matches the beginning declick amplitude of the tied-on note).
  // otherwise, amplitude ends at '0'.
  enddclic:i = (p3 < 0 ? 1 : 0)

  dclic:k = linseg:k(begdclic, 0.1, 1, abs(p3) - 0.2, 1, 0.1, enddclic)

  a1:a = buzz(0.305, pitchenv, 6, 1, -1)
  outall a1 * dclic
endin
</CsInstruments>
<CsScore>
// TIES SCORE
//p1  DECIMAL ALLOWS POLYPHONY.
i 5.1 0.0     -2     7.00
i 5.2 0.0     -2     7.04
i 5.1 2.0     -2     7.07
i 5.2 2.0     -2     7.11
i 5.1 4.0     -2     6.07
i 5.2 4.0     -2     7.00
i 5.1 6.0     2      7.00
i 5.2 6.0     2      6.00
i 5   8.1     .8     7.00
i 5   9.1     .8     7.04
i 5   10.1    .8     7.07
i 5   11.1    .8     7.00
e
</CsScore>
</CsoundSynthesizer>
