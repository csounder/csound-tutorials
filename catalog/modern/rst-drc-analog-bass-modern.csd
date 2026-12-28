<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-analog-bass-modern.csd: Dr.C: Thick Analog Bass
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Global sine table for oscillators
gsine@global:i = ftgen(0, 0, 4096, 10, 1)

// Global audio buses for reverb
gRvbL@global:a init 0
gRvbR@global:a init 0

// Master reverb instrument
instr 99
  WetL:a, WetR:a reverbsc gRvbL, gRvbR, 0.88, 8000
  outs (WetL * 0.5) * 4.2, (WetR * 0.5) * 4.2
  gRvbL = 0
  gRvbR = 0
endin

// Bass voice instrument
instr 1
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Rvb:i = p6                                              // Reverb send amount (0..1)

  // Oscillator 1: Saw wave
  Osc1:a = poscil:a(0.6, Freq * 0.998, gsine)
  // Oscillator 2: Slightly detuned saw wave
  Osc2:a = poscil:a(0.6, Freq * 1.002, gsine)

  Mix:a = (Osc1 + Osc2) * 0.5

  // Amplitude envelope
  EnvAmp:k = linsegr:k(0, 0.01, 1, p3 - 0.02, 0.8, 0.01, 0.001)

  // Filter cutoff envelope (ADSR for sweep)
  EnvFilt:k = expsegr:k(0.001, 0.05, 1, p3 - 0.1, 0.5, 0.05, 0.001)
  FiltCutoff:k = (EnvFilt * 0.8 + 0.2) * (Freq * 4) + 100 // Sweep from low to higher, relative to note freq
  FiltRes:k = 0.8                                         // High resonance for squelchy sound

  // Moog ladder filter
  Filt:a = moogladder(Mix * EnvAmp, FiltCutoff, FiltRes)

  aL:a, aR:a pan2 Filt, 0.5
  gRvbL = gRvbL + aL * Rvb
  gRvbR = gRvbR + aR * Rvb
  outs aL * 4.2, aR * 4.2
endin
</CsInstruments>
<CsScore>
i 99 0   40
i 1  0   1.5 40 0.6 0.2  // C2
i 1  1.5 1.5 45 0.6 0.2  // F2
i 1  3   1.5 47 0.6 0.2  // G2
i 1  4.5 1.5 40 0.6 0.2  // C2
e
</CsScore>
</CsoundSynthesizer>
