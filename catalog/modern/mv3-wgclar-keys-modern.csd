<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-wgclar-keys-modern.csd: Waveguide Clarinet
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  num:i = p4
  cps:i = cpsmidinn(p4)

  amp:k init 0.439    // controller 16, 0 to 6000

  stiff:k init -0.31  // controller 18, -.44 to -.18

  ngain:k init 0.25   // controller 74, 0 to .5
  vibf:k init 6       // controller 17, 0 to 12
  vamp:k init 0.5     // controller 19, 0 to 1

  sig:a = wgclar(amp, cps, stiff, 0.1, 0.1, ngain, vibf, vamp, 1)
  mgate:k = linsegr:k(0, 0.01, 1, 0.25, 0)
  outs sig * mgate, sig * mgate
endin
</CsInstruments>
<CsScore>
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
