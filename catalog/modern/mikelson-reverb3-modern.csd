<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-reverb3-modern.csd: Two Reverb Opcodes
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // SINE

zakinit 30, 30

// noise click for testing the decay curve of the reverb.
instr 1

  dur:i = p3
  iamp:i = p4
  ioutch:i = p5

  kamp:k = linseg:k(0, 0.002, iamp, 0.002, 0, dur - 0.004, 0)
  aout:a = rand:a(kamp)

  zaw aout, ioutch
  // outs      aout, aout

endin

// disk input
instr 2

  amps:i = p4
  amp:i = p5
  rate:i = p6
  sndin:i = p7
  ioutch:i = p8

  ain:a = diskin:a("guitar.aif", rate)
  zaw ain * amps, ioutch
  outs ain * amp, ain * amp

endin

// reverb
instr 10

  dur:i = p3
  revtm:i = p4
  iinch:i = p5

  ain:a = zar(iinch)                   // read the channel
  aout:a = reverb(ain, revtm)          // delay for time
  outs aout, -aout                     // output the channel

endin

// REVERB2
instr 11

  dur:i = p3
  revtm:i = p4
  hidif:i = p5
  iinch:i = p6

  ain:a = zar(iinch)                   // read the channel
  aout:a = reverb2(ain, revtm, hidif)  // delay for time
  outs aout, -aout                     // output the channel

endin
</CsInstruments>
<CsScore>
//  STA   DUR   AMP     OUTCH
// i1  0.0   .1    20000   1
//  STA DUR SEND AMP PITCH SOUNDIN OUTCH
i 2 0.0 2.0 .2   .2  1     12      1
i 2 3.0 2.0 .2   .2  1     12      1

//   STA DUR REVTIME INCH
i 10 0.0 2.5 1.5     1

//   STA DUR REVTIME HIDIFF INCH
i 11 3.0 2.5 1.5     .8     1
</CsScore>
</CsoundSynthesizer>
