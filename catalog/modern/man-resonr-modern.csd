<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-resonr-modern.csd: Resonr
// Sean Costello. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 9, 1, 1, .25)  // cosine table for gbuzz generator

// Written by Sean Costello
// Orchestra file for resonant filter sweep of a sawtooth-like waveform.
// The outputs of reson, resonr, and resonz are scaled by coefficients
// specified in the score, so that each filter can be heard on its own
// from the same instrument.

instr 1

  dur:i = p3
  begfreq:i = p4     // beginning of sweep frequency
  endfreq:i = p5     // ending of sweep frequency
  ibw:i = p6         // bandwidth of filters in Hz
  ifreq:i = p7       // frequency of gbuzz that is to be filtered
  amp:i = p8         // amplitude to scale output by
  ires:i = p9        // coefficient to scale amount of reson in output
  iresr:i = p10      // coefficient to scale amount of resonr in output
  iresz:i = p11      // coefficient to scale amount of resonz in output

  // Frequency envelope for reson cutoff
  kfreq:k = linseg:k(begfreq, dur * 0.5, endfreq, dur * 0.5, begfreq)

  // Amplitude envelope to prevent clicking
  env:k = linseg:k(0, 0.1, amp, dur - 0.2, amp, 0.1, 0)

  // Number of harmonics for gbuzz scaled to avoid aliasing
  harms:i = (sr * 0.4) / ifreq

  sig:a = gbuzz(1, ifreq, harms, 1, 0.9, 1) // "Sawtooth" waveform
  ain:a = env * sig  // output scaled by amp envelope
  ares:a = reson(ain, kfreq, ibw, 1)
  aresr:a = resonr(ain, kfreq, ibw, 1)
  aresz:a = resonz(ain, kfreq, ibw, 1)

  outall ares * ires + aresr * iresr + aresz * iresz

endin
</CsInstruments>
<CsScore>
// Written by Sean Costello

i 1 0  10 1 3000 200 100 .122 1 0 0  // reson output with bw = 200
i 1 10 10 1 3000 200 100 .122 0 1 0  // resonr output with bw = 200
i 1 20 10 1 3000 200 100 .122 0 0 1  // resonz output with bw = 200
e
</CsScore>
</CsoundSynthesizer>
