<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-deess-modern.csd: De-Esser
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// De-Esser
// made for this library by Dr.B & Dr.C, December 2026
// An s is a short burst of noise near 7,000 Hz, and a compressor makes it even worse.
// This one compares the high band with everything below it, so a soft s is found as well as a loud one.

opcode Level(a1:a, a2:a, att:k, rel:k):k  // how loud is it, in decibels? attack and release in milliseconds
  kpeak:k = max_k(max(abs(a1), abs(a2)), 1, 1)
  env:k init 0
  time:k = (kpeak > env ? att : rel)
  env = kpeak + (env - kpeak) * exp(-ksmps * 1000 / (sr * max(time, 0.1)))
  xout dbamp(env + 0.000001)
endop

opcode Split(ain:a, freq:k):(a, a)        // one sound becomes two bands. Added together, they are flat again
  low:a = butterlp(ain, freq)
  low = butterlp(low, freq)
  high:a = butterhp(ain, freq)
  high = butterhp(high, freq)
  xout low, high
endop

instr 1
  depth:k init 12                         // Take away, up to, in decibels, 0 to 30
  freq:k init 5000                        // The s begins at, 2500 to 10000
  sens:k init -6                          // Highs may be this loud against the rest, -30 to 12
  att:k init 1                            // Times: Attack, .2 to 20
  rel:k init 50                           // Times: Release, 10 to 300
  only:k init 0                           // Hear only what it takes away, 0 to 1
  ain:a = diskin2:a("mix-lead.wav", 1, p2, 1)
  alow:a, ahigh:a Split ain, freq
  khigh:k = Level(ahigh, ahigh, att, rel)
  klow:k = Level(alow, alow, att, rel)
  over:k = khigh - max(klow, -50) - sens  // an s: suddenly there is more above than below
  kgain:k = port(-limit(over * 1.5, 0, depth), 0.001)
  again:a = interp(ampdb(kgain))
  aout:a = alow + ahigh * again           // only the high band is turned down
  gone:a = ahigh * (1 - again)
  aout = aout + (gone - aout) * only
  outs aout, aout
endin

instr 2                                   // the voice as it is
  ain:a = diskin2:a("mix-lead.wav", 1, p2, 1)
  outs ain, ain
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
