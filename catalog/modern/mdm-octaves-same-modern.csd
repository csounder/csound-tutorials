<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-octaves-same-modern.csd: All Octaves Sound the Same
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
// synth waveform
gwave@global:i = ftgen(1, 0, 1024, 10, 1, 1, 1, 1)
// blending window
gblend@global:i = ftgen(2, 0, 1024, -19, 1, 0.5, 270, 0.5)

// Instrument #1 - use hsboscil in a MIDI instrument.
instr 1
  base:i = cpsoct(6)
  octcnt:i = 5

  // all octaves sound alike.
  tona:i = octmidinn(p4)
  // velocity is mapped to brightness
  brite:i = 0.861 * p5 / 127

  // Map an exponential envelope for the amplitude.
  env:k = expon:k(1, 1, 0.1)

  sig:a = hsboscil(env, tona, brite, base, gwave, gblend, octcnt)
  outall sig * 0.3
endin
</CsInstruments>
<CsScore>
// Play Instrument #1 for 1 minute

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
