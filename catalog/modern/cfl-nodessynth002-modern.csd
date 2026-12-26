<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-nodessynth002-modern.csd: Nodes Synth
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// f-tables

gsin@global:i = ftgen(1, 0, 4096, 10, 1)
gtri@global:i = ftgen(2, 0, 4096, 7, 0, 4096 / 4, 1, 4096 / 2, -1, 4096 / 4, 0)
gbsq@global:i = ftgen(3, 0, 4096, 7, 1, 4096 / 2, 1, 0, -1, 4096 / 2, -1)
gsaw@global:i = ftgen(4, 0, 4096, 7, 1, 4096, -1)
ghrm@global:i = ftgen(5, 0, 4096, 11, 12)

// global variables
gbpm@global:i = 120
gbtfrq@global:i = (gbpm / 60)

// instruments
instr 1

  amp:i = 2
  sigL:a = a(0)
  sigR:a = a(0)

  ampAtk:i = 1       // Envelope: Amplitude attack, 0.001 to 10
  ampDcy:i = 0       // Envelope: Amplitude decay, 0.001 to 10
  ampSus:i = 1       // Envelope: Amplitude sustain, 0 to 1
  ampRel:i = 1       // Envelope: Amplitude release, 0.001 to 10

  ampenv:a = madsr:a(ampAtk, ampDcy, ampSus, ampRel)

  frq:i = cpsmidinn(p4)
  amp1_:k init 0.4   // Set 1: Level, 0 to 1
  amp1:k = amp1_
  amp1 = port(amp1, 0.02, -1)
  pch1:k init 0      // Set 1: Pitch, -24 to 24
  frq1:k = frq * powoftwo(pch1 / 12)

  kwf:k init 1       // Waveform, 1 to 5

  sigA1:a = oscilikt:a(amp * amp1, frq1, kwf)
  sigB1:a = oscil:a(amp * amp1 * 0.1, frq1 * 0.5, 1)
  sigC1:a = oscil:a(amp * amp1 * 0.03, frq1 * 0.25, 1)
  sig1:a = (sigA1 + sigB1 + sigC1) / 2
  fratio1_:k init 1  // Set 1: Ratio, 0.5 to 16
  fratio1:k = fratio1_
  fratio1 = port(fratio1, 0.1, -1)
  frq1 = frq * fratio1
  fscale1:k = 0.95 + fratio1 * 0.05
  sig1 = butbp(sig1 * fscale1, frq1, 300)

  sig1 = butlp(sig1, frq1)
  pan1_:k init 0.2   // Set 1: Pan, 0 to 1
  pan1:k = pan1_
  pan1 = port(pan1, 0.1, -1)

  sigL = sigL + (sig1 * (1 - pan1) * ampenv)
  sigR = sigR + (sig1 * pan1 * ampenv)
  amp2_:k init 0.3   // Set 2: Level, 0 to 1
  amp2:k = amp2_
  amp2 = port(amp2, 0.02, -1)
  pch2:k init 0      // Set 2: Pitch, -24 to 24
  frq2:k = frq * powoftwo(pch2 / 12)

  kwf init 1         // Waveform, 1 to 5

  sigA2:a = oscilikt:a(amp * amp2, frq2, kwf)
  sigB2:a = oscil:a(amp * amp2 * 0.1, frq2 * 0.5, 1)
  sigC2:a = oscil:a(amp * amp2 * 0.03, frq2 * 0.25, 1)
  sig2:a = (sigA2 + sigB2 + sigC2) / 2
  fratio2_:k init 2  // Set 2: Ratio, 0.5 to 16
  fratio2:k = fratio2_
  fratio2 = port(fratio2, 0.1, -1)
  frq2 = frq * fratio2
  fscale2:k = 0.95 + fratio2 * 0.05
  sig2 = butbp(sig2 * fscale2, frq2, 300)

  sig2 = butlp(sig2, frq2)
  pan2_:k init 0.4   // Set 2: Pan, 0 to 1
  kpan2:k = pan2_
  kpan2 = port(kpan2, 0.1, -1)

  sigL = sigL + (sig2 * (1 - kpan2) * ampenv)
  sigR = sigR + (sig2 * kpan2 * ampenv)
  amp3_:k init 0.25  // Set 3: Level, 0 to 1
  amp3:k = amp3_
  amp3 = port(amp3, 0.02, -1)
  pch3:k init 0      // Set 3: Pitch, -24 to 24
  frq3:k = frq * powoftwo(pch3 / 12)

  kwf init 1         // Waveform, 1 to 5

  sigA3:a = oscilikt:a(amp * amp3, frq3, kwf)
  sigB3:a = oscil:a(amp * amp3 * 0.1, frq3 * 0.5, 1)
  sigC3:a = oscil:a(amp * amp3 * 0.03, frq3 * 0.25, 1)
  sig3:a = (sigA3 + sigB3 + sigC3) / 2
  fratio3_:k init 3  // Set 3: Ratio, 0.5 to 16
  fratio3:k = fratio3_
  fratio3 = port(fratio3, 0.1, -1)
  frq3 = frq * fratio3
  fscale3:k = 0.95 + fratio3 * 0.05
  sig3 = butbp(sig3 * fscale3, frq3, 300)

  sig3 = butlp(sig3, frq3)
  pan3_:k init 0.6   // Set 3: Pan, 0 to 1
  pan3:k = pan3_
  pan3 = port(pan3, 0.1, -1)

  sigL = sigL + (sig3 * (1 - pan3) * ampenv)
  sigR = sigR + (sig3 * pan3 * ampenv)
  amp4_:k init 0.2   // Set 4: Level, 0 to 1
  amp4:k = amp4_
  amp4 = port(amp4, 0.02, -1)
  pch4:k init 12     // Set 4: Pitch, -24 to 24
  frq4:k = frq * powoftwo(pch4 / 12)

  kwf init 1         // Waveform, 1 to 5

  sigA4:a = oscilikt:a(amp * amp4, frq4, kwf)
  sigB4:a = oscil:a(amp * amp4 * 0.1, frq4 * 0.5, 1)
  sigC4:a = oscil:a(amp * amp4 * 0.03, frq4 * 0.25, 1)
  sig4:a = (sigA4 + sigB4 + sigC4) / 2
  fratio4_:k init 5  // Set 4: Ratio, 0.5 to 16
  fratio4:k = fratio4_
  fratio4 = port(fratio4, 0.1, -1)
  frq4 = frq * fratio4
  fscale4:k = 0.95 + fratio4 * 0.05
  sig4 = butbp(sig4 * fscale4, frq4, 300)

  sig4 = butlp(sig4, frq4)
  pan4_:k init 0.8   // Set 4: Pan, 0 to 1
  pan4:k = pan4_
  pan4 = port(pan4, 0.1, -1)

  sigL = sigL + (sig4 * (1 - pan4) * ampenv)
  sigR = sigR + (sig4 * pan4 * ampenv)

  sigL = clip(sigL, 0, 1)
  sigR = clip(sigR, 0, 1)
  outs sigL, sigR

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
