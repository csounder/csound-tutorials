<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-analog-kick-modern.csd: An Analog Kick with Fewer Bits
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

ga1@global:a init 0
turnon 2

instr 1                             // Analog Kick Drum

  // ; Pitched: Change to the tonic of your piece
  att:i = 440
  sus:i = 55

  cps:k = linseg:k(att, 0.001, sus) // Quick Pitch envelope
  amp:k = expseg:k(1, 0.25, 0.001)  // Amplitude envelope
  kbR:k = linseg:k(2, 0.01, 16)     // BitRate envelope

  // ; Uncomment to change from FM source to Sine Wave source
  aout:a = foscil(0.9, cps, 0.51, 0.95, 3, 1)
  // aout oscil .9, kcps, 1

  kin:k = downsamp(aout)            // Downsampler
  kin = kin + 1
  kin = kin * (kbR / 2)
  kin = int(kin)
  aout = upsamp(kin)
  aout = aout * (2 / kbR) - 1
  aout = butterlp(aout, 3000)       // Low Pass filter set to 3khz

  outs (aout * amp) * 0.43, (aout * amp) * 0.43
  ga1 = aout * amp
endin

instr 2                             // global Reverb
  rev:i = 0.4                       // Change to set wetness (range: 0-1)

  a1:a, a2:a reverbsc ga1, ga1, rev, 2000
  outs a1 * 0.43, a2 * 0.43
  ga1 = 0
endin
</CsInstruments>
<CsScore>
t 0 130  // tempo

b0
i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 1
b4
i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 1
b8
i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 1
b12
i 1 0    1
i 1 1    1
i 1 2    1
i 1 3    1
i 1 4    1
i 1 4.1  1
i 1 4.2  1
i 1 4.3  1
i 1 4.4  1
i 1 4.5  1
i 1 4.55 1
i 1 4.6  1
i 1 4.65 1
i 1 4.7  1
i 1 4.75 1
i 1 4.8  1
i 1 4.85 1
i 1 4.9  1
i 1 4.95 1
i 1 5    1
b16
i 1 0 1
</CsScore>
</CsoundSynthesizer>
