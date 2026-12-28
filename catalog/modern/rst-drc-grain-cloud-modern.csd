<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-grain-cloud-modern.csd: Dr.C: Granular Cloud
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// Granular cloud: each held note is a swarm of tiny grains cut from a
// synthesized source waveform, with random pitch scatter and stereo spread.

// source waveform: bright additive saw-like cycle (1/n partials)
gSrc@global:i = ftgen(1, 0, 8192, 10, 1, 0.5, 0.33, 0.25, 0.2, 0.17, 0.14, 0.125, 0.11, 0.1, 0.09, 0.083)
// grain window: Hanning
gWin@global:i = ftgen(2, 0, 8192, 20, 2, 1)

gDryL@global:a init 0
gDryR@global:a init 0
gRvbL@global:a init 0
gRvbR@global:a init 0

// default parameter values (a live version drives these from controls)
gDensity@global:k init 45  // grains per second (total per voice)
gSize@global:k init 0.12   // grain duration, seconds
gScatter@global:k init 18  // random pitch scatter, cents
gSpread@global:k init 0.8  // stereo spread 0..1
gTone@global:k init 3500   // lowpass cutoff, Hz
gRvbSend@global:k init 0.7
gDecay@global:k init 0.9
gLevel@global:k init 0.5
gAttack@global:i = 4
gRelease@global:i = 8

// Cloud voice: p4 = Hz, p5 = amp
instr 1
  Freq:i = p4
  Amp:i = p5
  SeedA:i = random:i(0.1, 0.9)
  SeedB:i = random:i(0.1, 0.9)

  Env:k = linsegr(0, gAttack, 1, gRelease, 0)

  // slow wandering so the cloud never sits still
  Wander:k = jspline(1, 0.05, 0.2)
  Dens:k = limit(gDensity * (1 + 0.15 * Wander), 2, 220)
  Dur:k = limit(gSize * (1 - 0.12 * Wander), 0.01, 0.6)

  // pitch scatter: cents -> maximum random deviation in Hz
  Fmd:k = Freq * (pow(2, gScatter / 1200) - 1)

  // keep loudness steady as grains overlap more
  Norm:k = 1 / sqrt(max(Dens * Dur, 1))

  // two grain streams panned apart by Spread
  aG1:a = grain3(Freq, 0, Fmd, 0.5, Dur, Dens * 0.5, 100, gSrc, gWin, 0, 0, SeedA)
  aG2:a = grain3(Freq, 0, Fmd, 0.5, Dur, Dens * 0.5, 100, gSrc, gWin, 0, 0, SeedB)

  aG1 = butterlp(butterlp(aG1, gTone), gTone)
  aG2 = butterlp(butterlp(aG2, gTone), gTone)

  PanMov:k = jspline(0.12, 0.05, 0.2)
  Pan1:k = limit(0.5 - 0.5 * gSpread + PanMov * gSpread, 0, 1)
  kPan2:k = limit(0.5 + 0.5 * gSpread - PanMov * gSpread, 0, 1)

  aL1:a, aR1:a pan2 aG1, Pan1
  aL2:a, aR2:a pan2 aG2, kPan2

  aL:a = (aL1 + aL2) * Norm * Env * Amp
  aR:a = (aR1 + aR2) * Norm * Env * Amp

  gDryL += aL
  gDryR += aR
  gRvbL += aL * gRvbSend
  gRvbR += aR * gRvbSend
endin

// Master: reverb + soft clip
instr 99
  RvL:a, RvR:a reverbsc gRvbL, gRvbR, gDecay, 6000
  OutL:a = tanh((gDryL + RvL * 0.8) * gLevel * 1.5)
  OutR:a = tanh((gDryR + RvR * 0.8) * gLevel * 1.5)
  outs OutL, OutR
  clear gDryL, gDryR, gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 99 0 34

// D minor 9 cloud, staggered entrances (upper register)
i 1 0 20 146.83 0.30
i 1 2 18 220.00 0.26
i 1 4 16 349.23 0.22
i 1 6 14 523.25 0.18
i 1 8 12 659.25 0.15
e
</CsScore>
</CsoundSynthesizer>
