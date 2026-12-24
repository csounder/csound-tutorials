<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-beat-based-p3-modern.csd: Lengths in Beats
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  spb:i = p3    // Get the seconds-per-beat value
  p3 = p3 * p4  // Reset the duration

  a1:a = oscils(0.707, 100, -1)

  // Beat based enveloped assumes the duration is 4 beats long
  env:a = linseg:a(1, 1 * spb, 0, 0, 1, 0.5 * spb, 0, 0, 1, 0.5 * spb, 0, 0, 1, 1 * spb, 0, 0, 1, 0.75 * spb, 0, 0, 1, 0.25 * spb, 0)

  outall a1 * env
endin
</CsInstruments>
<CsScore>
t 0 133

i 1 0  1 4
i 1 4  1 4
i 1 8  1 4
i 1 12 1 4
</CsScore>
</CsoundSynthesizer>
