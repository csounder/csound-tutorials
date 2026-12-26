<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-piano-phase-modern.csd: An Electric Piano for Phase Music
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)

instr 1                        // gui
  gndxatt@global:k init 0.002  // Index 1: Attack, 0.001 to 8
  gndxdec@global:k init 5      // Index 1: Decay, 0 to 15
  gndxslev@global:k init 0     // Index 1: Sustain, 0 to 1
  gndxrel@global:k init 0.1    // Index 1: Release, 0 to 15
  gndxatt2@global:k init 0.002 // Index 2: Attack, 0.001 to 8
  gndxdec2@global:k init 5     // Index 2: Decay, 0 to 15
  gndxslev2@global:k init 0    // Index 2: Sustain, 0 to 1
  gndxrel2@global:k init 0.1   // Index 2: Release, 0 to 15
  gampatt@global:k init 0.002  // Amplitude: Attack, 0.001 to 8
  gampdec@global:k init 6      // Amplitude: Decay, 0 to 15
  gampslev@global:k init 0     // Amplitude: Sustain, 0 to 1
  gamprel@global:k init 0.1    // Amplitude: Release, 0 to 15
  gcutoff@global:k init 6000   // Filter: Cutoff, 100 to 8000
  greson@global:k init 1       // Filter: Resonance, 1 to 100
  gpan@global:k init 0.5       // Pan, 0 to 1
  gchorus@global:k init 0.333  // Chorus, 0 to 1
  gvol@global:k init 1         // Volume, 0 to 1
  gmodratio@global:k init 1    // Modulation: Ratio 1, 0.005 to 20
  gmodratio2@global:k init 2   // Modulation: Ratio 2, 0.005 to 20
  gindex@global:k init 3       // Modulation: Index 1, 0.005 to 20
  gindex2@global:k init 2      // Modulation: Index 2, 0.005 to 20
endin

instr 2                        // FM (PM)
  cps:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127

  i1div2pi:i = 0.1592
  panR:i = i(gpan)
  panL:i = 1 - panR

  vol:k = 0.61 * gvol
  peakdev:k = amp * gindex * i1div2pi
  peakdev2:k = amp * gindex2 * i1div2pi

  // envelopes
  ndxenv:k = madsr:k(i(gndxatt), i(gndxdec), i(gndxslev) + 0.0000001, i(gndxrel))
  ndxenv2:k = madsr:k(i(gndxatt2), i(gndxdec2), i(gndxslev2) + 0.0000001, i(gndxrel2))
  ampenv:k = madsr:k(i(gampatt), i(gampdec), i(gampslev) + 0.0000001, i(gamprel))

  // stereo "chorus" enrichment using jitter
  jitL:k = jitter(i(gchorus) * 3, 2, 5.3)
  jitR:k = jitter(i(gchorus) * 3, 1.5, 5)

  // modulators
  Modulator:a = oscil:a(peakdev * ndxenv, cps * gmodratio, 1)
  Modulator2:a = oscil:a(peakdev2 * ndxenv2, cps * gmodratio2, 1)
  CarrierL:a = phasor:a(cps + jitL)
  CarrierR:a = phasor:a(cps + jitR)
  CarrierL = table:a(CarrierL + Modulator + Modulator2, 1, 1, 0, 1)
  CarrierR = table:a(CarrierR + Modulator + Modulator2, 1, 1, 0, 1)
  SigL:a = CarrierL * amp * ampenv
  SigR:a = CarrierR * amp * ampenv

  FilterL:a = bqrez(SigL, gcutoff, greson)
  FilterR:a = bqrez(SigR, gcutoff, greson)
  FilterL = balance(FilterL, SigL)
  FilterR = balance(FilterR, SigR)
  outs FilterL * vol * panL, FilterR * vol * panR
endin

instr 3                        // init

endin
</CsInstruments>
<CsScore>
i 1 0 14  // gui
i 3 1 0  // init
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
