<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-karpls-modern.csd: Karplus-Strong by Hand
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Karplus Strong Algorithm Demonstration
// This is a crude implementation of the Karplus-Strong Plucked String Algorithm
// It simply fills a delay line with noise, then feeds the output through a tone
// filter and back into the delay line.  The pitch produced is determined by the
// length of the delay line, and the "pluck" effect caused by the lowpass filter
// in the feedback loop, which gradually removes the high frequencies from the
// noise, eventually leaving nothing but the fundamental frequency of the line.
// Study this to see how the basic algorithm works, but use Pluck in real life.
// RP
instr 1
  // roll your own pluck instrument
  cps:i = cpspch(p5)            // desired pitch in PCH
  sig:a init 0                  // INITIALIZE asig VARIABLE
  kcount:k init 1 / cps * kr    // and loop counter (see below)

  // use a delay line of length 1/CPS:

  del:a delayr 1 / cps          // delay of 1/CPS seconds
  sig = tone(del, sr / 2)       // filter the output

  // but at the first k, fill the delay line with noise:

  if (kcount < 0) kgoto resume  // skip over after line filled
kloop:                          // loop to fill delay
  sig = rand:a(p4, -1)          // with white noise
  kcount = kcount - 1           // decrement loop counter

resume:
  delayw sig                    // delay line input (always get here)

  if (kcount >= 0) kgoto kloop  // LOOP ONLY kcount TIMES AT START

  outall sig
endin
</CsInstruments>
<CsScore>
// Test score for Karplus Strong Demo Instrument
i 1 0 2 .916 6.00
i 1 + . .    7.00
i 1 + . .    8.00
i 1 + . .    9.00
e
</CsScore>
</CsoundSynthesizer>
