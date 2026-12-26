<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-phase-mod-synth-modern.csd: Phase Modulation with Seven Operators
// Unknown author. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Make sure CsOptions are not ignored in the preferences,
// Otherwise Realtime MIDI input will not work.

chn_k "op7amp", 3
chn_k "op7ratio", 3

chn_k "op7att", 3
chn_k "op7dec", 3
chn_k "op7sus", 3
chn_k "op7rel", 3

chn_k "op6amp", 3
chn_k "op6ratio", 3

chn_k "op6att", 3
chn_k "op6dec", 3
chn_k "op6sus", 3
chn_k "op6rel", 3

chn_k "op5amp", 3
chn_k "op5ratio", 3

chn_k "op5att", 3
chn_k "op5dec", 3
chn_k "op5sus", 3
chn_k "op5rel", 3

chn_k "op4amp", 3
chn_k "op4ratio", 3

chn_k "op4att", 3
chn_k "op4dec", 3
chn_k "op4sus", 3
chn_k "op4rel", 3

chn_k "op3amp", 3
chn_k "op3ratio", 3

chn_k "op3att", 3
chn_k "op3dec", 3
chn_k "op3sus", 3
chn_k "op3rel", 3

chn_k "op2amp", 3
chn_k "op2ratio", 3

chn_k "op2att", 3
chn_k "op2dec", 3
chn_k "op2sus", 3
chn_k "op2rel", 3

chn_k "op1amp", 3
chn_k "op1ratio", 3

chn_k "op1att", 3
chn_k "op1dec", 3
chn_k "op1sus", 3
chn_k "op1rel", 3

chn_k "fb1", 3

instr 1
  // icps cpsmidi
  cps:i = cpsmidinn(p4)

  op7amp:k init 0.882873  // Operator 7: Amplitude, 0 to 1
  op7ratio:k init 1       // Operator 7: Ratio, 0 to 12

  op7att:k init 1.85216   // Operator 7: A, 1e-06 to 3
  op7dec:k init 0.12376   // Operator 7: D, 1e-06 to 2
  op7sus:k init 0.0154516 // Operator 7: S, 0 to 1
  op7rel:k init 1.01259   // Operator 7: R, 1e-06 to 4

  op6amp:k init 0.61456   // Operator 6: Amplitude, 0 to 1
  op6ratio:k init 5       // Operator 6: Ratio, 0 to 12

  op6att:k init 1.79552   // Operator 6: A, 1e-06 to 3
  op6dec:k init 0.565831  // Operator 6: D, 1e-06 to 2
  op6sus:k init 0.704098  // Operator 6: S, 0 to 1
  op6rel:k init 0.916266  // Operator 6: R, 1e-06 to 4

  op5amp:k init 0.712429  // Operator 5: Amplitude, 0 to 1
  op5ratio:k init 1       // Operator 5: Ratio, 0 to 12

  op5att:k init 1.51931   // Operator 5: A, 1e-06 to 3
  op5dec:k init 0.760903  // Operator 5: D, 1e-06 to 2
  op5sus:k init 0.272951  // Operator 5: S, 0 to 1
  op5rel:k init 0.611716  // Operator 5: R, 1e-06 to 4

  op4amp:k init 0.0282205 // Operator 4: Amplitude, 0 to 1
  op4ratio:k init 3       // Operator 4: Ratio, 0 to 12

  op4att:k init 1.85547   // Operator 4: A, 1e-06 to 3
  op4dec:k init 1.85547   // Operator 4: D, 1e-06 to 2
  op4sus:k init 1         // Operator 4: S, 0 to 1
  op4rel:k init 0.808821  // Operator 4: R, 1e-06 to 4

  op3amp:k init 0.607939  // Operator 3: Amplitude, 0 to 1
  op3ratio:k init 1       // Operator 3: Ratio, 0 to 12

  op3att:k init 0.876041  // Operator 3: A, 1e-06 to 3
  op3dec:k init 0.685323  // Operator 3: D, 1e-06 to 2
  op3sus:k init 0.874917  // Operator 3: S, 0 to 1
  op3rel:k init 0.246831  // Operator 3: R, 1e-06 to 4

  op2amp:k init 0.822461  // Operator 2: Amplitude, 0 to 1
  op2ratio:k init 2       // Operator 2: Ratio, 0 to 12

  op2att:k init 1.93253   // Operator 2: A, 1e-06 to 3
  op2dec:k init 0.213936  // Operator 2: D, 1e-06 to 2
  op2sus:k init 0.919564  // Operator 2: S, 0 to 1
  op2rel:k init 1.47231   // Operator 2: R, 1e-06 to 4

  op1amp:k init 0.418431  // Operator 1: Amplitude, 0 to 1
  op1ratio:k init 1       // Operator 1: Ratio, 0 to 12

  op1att:k init 0.25791   // Operator 1: A, 1e-06 to 3
  op1dec:k init 0.32575   // Operator 1: D, 1e-06 to 2
  op1sus:k init 0.261185  // Operator 1: S, 0 to 1
  op1rel:k init 1.78433   // Operator 1: R, 1e-06 to 4

  fb1:k init 0            // Feedback, 0 to 1
  op6:a init 0

  fase7:a = phasor:a(cps * op7ratio)
  op7:a = table3:a(fase7 + (fb1 * op6), 1, 1, 0, 1)
  env7:a = madsr:a(i(op7att), i(op7dec), i(op7sus), i(op7rel))

  fase6:a = phasor:a(cps * op6ratio)
  op6 = table3:a(fase6 + (op7 * op7amp * env7), 1, 1, 0, 1)
  env6:a = madsr:a(i(op6att), i(op6dec), i(op6sus), i(op6rel))

  fase5:a = phasor:a(cps * op5ratio)
  op5:a = table3:a(fase5, 1, 1, 0, 1)
  env5:a = madsr:a(i(op5att), i(op5dec), i(op5sus), i(op5rel))

  fase4:a = phasor:a(cps * op4ratio)
  op4:a = table3:a(fase4 + (op5 * op5amp * env5), 1, 1, 0, 1)
  env4:a = madsr:a(i(op4att), i(op4dec), i(op4sus), i(op4rel))

  fase3:a = phasor:a(cps * op3ratio)
  op3:a = table3:a(fase3, 1, 1, 0, 1)
  env3:a = madsr:a(i(op3att), i(op3dec), i(op3sus), i(op3rel))

  fase2:a = phasor:a(cps * op2ratio)
  op2:a = table3:a(fase2 + (op3 * op3amp * env3), 1, 1, 0, 1)
  env2:a = madsr:a(i(op2att), i(op2dec), i(op2sus), i(op2rel))

  fase1:a = phasor:a(cps * op1ratio)
  op1:a = table3:a(fase1 + (op2 * op2amp * env2) + (op4 * op4amp * env4), 1, 1, 0, 1)
  env1:a = madsr:a(i(op1att), i(op1dec), i(op1sus), i(op1rel))

  outs ((op1 * op1amp * env1) + (op6 * op6amp * env6)) * 0.37, ((op1 * op1amp * env1) + (op6 * op6amp * env6)) * 0.37
endin

instr 99                  // randomize harmonic
  krand:k = random:k(0, 1)
  chnset krand, "op7amp"
  krand = random:k(-6, 6)
  krand = int(krand)
  krand = (krand < 0 ? 1 / krand : krand)
  krand = (krand == 0 ? 1 : abs(krand))
  chnset krand, "op7ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op7att"
  krand = random:k(0.01, 1)
  chnset krand, "op7dec"
  krand = random:k(0.01, 1)
  chnset krand, "op7sus"
  krand = random:k(0.01, 2)
  chnset krand, "op7rel"

  krand = random:k(0, 1)
  chnset krand, "op6amp"
  krand = random:k(-6, 6)
  krand = int(krand)
  krand = (krand < 0 ? 1 / krand : krand)
  krand = (krand == 0 ? 1 : abs(krand))
  chnset krand, "op6ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op6att"
  krand = random:k(0.01, 1)
  chnset krand, "op6dec"
  krand = random:k(0.01, 1)
  chnset krand, "op6sus"
  krand = random:k(0.01, 2)
  chnset krand, "op6rel"

  krand = random:k(0, 1)
  chnset krand, "op5amp"
  krand = random:k(-6, 6)
  krand = int(krand)
  krand = (krand < 0 ? 1 / krand : krand)
  krand = (krand == 0 ? 1 : abs(krand))
  chnset krand, "op5ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op5att"
  krand = random:k(0.01, 1)
  chnset krand, "op5dec"
  krand = random:k(0.01, 1)
  chnset krand, "op5sus"
  krand = random:k(0.01, 2)
  chnset krand, "op5rel"

  krand = random:k(0, 1)
  chnset krand, "op4amp"
  krand = random:k(-6, 6)
  krand = int(krand)
  krand = (krand < 0 ? 1 / krand : krand)
  krand = (krand == 0 ? 1 : abs(krand))
  chnset krand, "op4ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op4att"
  chnset krand, "op4dec"
  chnset krand, "op4sus"
  krand = random:k(0.01, 2)
  chnset krand, "op4rel"

  krand = random:k(0, 1)
  chnset krand, "op3amp"
  krand = random:k(-6, 6)
  krand = int(krand)
  krand = (krand < 0 ? 1 / krand : krand)
  krand = (krand == 0 ? 1 : abs(krand))
  chnset krand, "op3ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op3att"
  krand = random:k(0.01, 1)
  chnset krand, "op3dec"
  krand = random:k(0.01, 1)
  chnset krand, "op3sus"
  krand = random:k(0.01, 2)
  chnset krand, "op3rel"

  krand = random:k(0, 1)
  chnset krand, "op2amp"
  krand = random:k(-6, 6)
  krand = int(krand)
  krand = (krand < 0 ? 1 / krand : krand)
  krand = (krand == 0 ? 1 : abs(krand))
  chnset krand, "op2ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op2att"
  krand = random:k(0.01, 1)
  chnset krand, "op2dec"
  krand = random:k(0.01, 1)
  chnset krand, "op2sus"
  krand = random:k(0.01, 2)
  chnset krand, "op2rel"

  krand = random:k(0, 1)
  chnset krand, "op1amp"
  krand = random:k(-6, 6)
  krand = int(krand)
  krand = (krand < 0 ? 1 / krand : krand)
  krand = (krand == 0 ? 1 : abs(krand))
  chnset krand, "op1ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op1att"
  krand = random:k(0.01, 1)
  chnset krand, "op1dec"
  krand = random:k(0.01, 1)
  chnset krand, "op1sus"
  krand = random:k(0.01, 2)
  chnset krand, "op1rel"
  krand = random:k(0, 0.05)
  chnset krand, "fb1"

  turnoff
endin

instr 100                 // randomize
  krand:k = random:k(0, 1)
  chnset krand, "op7amp"
  krand = random:k(0.1, 6)
  chnset krand, "op7ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op7att"
  krand = random:k(0.01, 1)
  chnset krand, "op7dec"
  krand = random:k(0.01, 1)
  chnset krand, "op7sus"
  krand = random:k(0.01, 2)
  chnset krand, "op7rel"

  krand = random:k(0, 1)
  chnset krand, "op6amp"
  krand = random:k(0.1, 6)
  chnset krand, "op6ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op6att"
  krand = random:k(0.01, 1)
  chnset krand, "op6dec"
  krand = random:k(0.01, 1)
  chnset krand, "op6sus"
  krand = random:k(0.01, 2)
  chnset krand, "op6rel"

  krand = random:k(0, 1)
  chnset krand, "op5amp"
  krand = random:k(0.1, 6)
  chnset krand, "op5ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op5att"
  krand = random:k(0.01, 1)
  chnset krand, "op5dec"
  krand = random:k(0.01, 1)
  chnset krand, "op5sus"
  krand = random:k(0.01, 2)
  chnset krand, "op5rel"

  krand = random:k(0, 1)
  chnset krand, "op4amp"
  krand = random:k(0.1, 6)
  chnset krand, "op4ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op4att"
  chnset krand, "op4dec"
  chnset krand, "op4sus"
  krand = random:k(0.01, 2)
  chnset krand, "op4rel"

  krand = random:k(0, 1)
  chnset krand, "op3amp"
  krand = random:k(-6, 6)
  chnset krand, "op3ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op3att"
  krand = random:k(0.01, 1)
  chnset krand, "op3dec"
  krand = random:k(0.01, 1)
  chnset krand, "op3sus"
  krand = random:k(0.01, 2)
  chnset krand, "op3rel"

  krand = random:k(0, 1)
  chnset krand, "op2amp"
  krand = random:k(0.1, 6)
  chnset krand, "op2ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op2att"
  krand = random:k(0.01, 1)
  chnset krand, "op2dec"
  krand = random:k(0.01, 1)
  chnset krand, "op2sus"
  krand = random:k(0.01, 2)
  chnset krand, "op2rel"

  krand = random:k(0, 1)
  chnset krand, "op1amp"
  krand = random:k(0.1, 6)
  chnset krand, "op1ratio"

  krand = random:k(0.01, 2)
  chnset krand, "op1att"
  krand = random:k(0.01, 1)
  chnset krand, "op1dec"
  krand = random:k(0.01, 1)
  chnset krand, "op1sus"
  krand = random:k(0.01, 2)
  chnset krand, "op1rel"
  krand = random:k(0, 0.1)
  chnset krand, "fb1"

  turnoff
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

i 99  0 1
i 100 0 1
</CsScore>
</CsoundSynthesizer>
