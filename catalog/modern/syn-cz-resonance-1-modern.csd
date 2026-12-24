<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-cz-resonance-1-modern.csd: Casio CZ Resonance
// Anthony Kozar. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1, 270)  // inverted cosine
Tab5@global:i = ftgen(5, 0, 4097, 7, 0.0, 2048, 1.0, 2049, 0.0)  // unipolar triangle
Tab6@global:i = ftgen(6, 0, 4097, 7, 1.0, 2048, 1.0, 2049, 0.0)  // "trapezoid"

// Sawtooth Resonance waveform.
// Smoothing function is just the inverted
// master phasor.

// The Wikipedia article shows an inverted cosine as the
// stored waveform, which implies that it must be
// unipolar for the smoothing to work.  I have
// substituted a sine wave in the first phrase to
// keep the output bipolar.  The second phrase
// demonstrates the much "rezzier" sound of the
// bipolar cosine due to discontinuities.

instr 1
  freq:i = cpspch(p4)
  nitReson:i = p5
  itable:i = p6
  maxamp:i = 0.854
  nosync:a init 0.0

  slavecps:k = line:k(freq * nitReson, p3, freq)
  master:a, sync:a syncphasor freq, nosync    // pair of phasors
  slave:a, sync2:a syncphasor slavecps, sync  // slave synced to master
  osc:a = tablei:a(slave, itable, 1)          // use slave phasor to read a (co)sine table
  aout:a = osc * (1.0 - master)               // inverted master smoothes jumps
  declick:a = linseg:a(0.0, 0.05, 1.0, p3 - 0.1, 1.0, 0.05, 0.0)

  outall aout * declick * maxamp
endin

// Triangle or Trapezoidal Resonance waveform.
// Uses a second table to change the shape of
// the smoothing function.  (This is my best
// guess so far as to how these worked).

// The cosine table works fine with the triangular
// smoothing but we once again need to use a sine
// table with the trapezoidal smoothing.

// (It might be interesting to be able to vary the
// "width" of the trapezoid.  This could be done
// with the pdhalf opcode).

instr 2
  freq:i = cpspch(p4)
  nitReson:i = p5
  itable:i = p6
  smoothtbl:i = p7
  maxamp:i = 0.854
  nosync:a init 0.0

  slavecps:k = line:k(freq * nitReson, p3, freq)
  master:a, sync:a syncphasor freq, nosync    // pair of phasors
  slave:a, sync2:a syncphasor slavecps, sync  // slave synced to master
  osc:a = tablei:a(slave, itable, 1)          // use slave phasor to read a (co)sine table
  smooth:a = tablei:a(master, smoothtbl, 1)   // use master phasor to read smoothing table
  aout:a = osc * smooth
  declick:a = linseg:a(0.0, 0.05, 1.0, p3 - 0.1, 1.0, 0.05, 0.0)

  outall aout * declick * maxamp
endin
</CsInstruments>
<CsScore>
//Sawtooth resonance with a    sine table
i 1        0         1    7.00 5.0  1
i .        +         0.5  7.02 4.0
i .        +         .    7.05 3.0
i .        +         .    7.07 2.0
i .        +         .    7.09 1.0
i .        +         2    7.06 12.0
f 0 6
s

//Sawtooth resonance with a    cosine table
i 1        0         1    7.00 5.0    3
i .        +         0.5  7.02 4.0
i .        +         .    7.05 3.0
i .        +         .    7.07 2.0
i .        +         .    7.09 1.0
i .        +         2    7.06 12.0
f 0 6
s

//  Triangle resonance with a    cosine table
i 2 0        1         7.00 5.0  3      5
i . +        0.5       7.02 4.0
i . +        .         7.05 3.0
i . +        .         7.07 2.0
i . +        .         7.09 1.0
i . +        2         7.06 12.0
f 0 6
s

// Trapezoidal resonance with a sine table
i 2 0 1   7.00 5.0  1 6
i . + 0.5 7.02 4.0
i . + .   7.05 3.0
i . + .   7.07 2.0
i . + .   7.09 1.0
i . + 2   7.06 12.0

e
</CsScore>
</CsoundSynthesizer>
