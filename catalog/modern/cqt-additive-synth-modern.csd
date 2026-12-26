<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-additive-synth-modern.csd: Additive Synth, Mono
// Unknown author. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

maxalloc 1, 1           // Monophonic synth

chn_k "amp1", 3
chn_k "amp10", 3
chn_k "amp11", 3
chn_k "amp12", 3
chn_k "amp2", 3
chn_k "amp3", 3
chn_k "amp4", 3
chn_k "amp5", 3
chn_k "amp6", 3
chn_k "amp7", 3
chn_k "amp8", 3
chn_k "amp9", 3
chn_k "fac1", 3
chn_k "fac10", 3
chn_k "fac11", 3
chn_k "fac12", 3
chn_k "fac2", 3
chn_k "fac3", 3
chn_k "fac4", 3
chn_k "fac5", 3
chn_k "fac6", 3
chn_k "fac7", 3
chn_k "fac8", 3
chn_k "fac9", 3
chn_k "freq", 3
chn_k "freq1", 2
chn_k "freq10", 2
chn_k "freq11", 2
chn_k "freq12", 2
chn_k "freq2", 2
chn_k "freq3", 2
chn_k "freq4", 2
chn_k "freq5", 2
chn_k "freq6", 2
chn_k "freq7", 2
chn_k "freq8", 2
chn_k "freq9", 2
chn_k "level", 1
chn_k "rel", 1
chn_k "reset", 1

instr 1                 // Additive Synth

  kgoto skipinit
  if cpsmidinn(p4) != 0 then
  chnset cpsmidinn(p4), "freq"
  endif
skipinit:

  reset:k init 0        // Reset
  resettrig:k = changed(reset)

  if resettrig == 1 then
  if reset == 1 then
  reinit skipinit
  endif
  endif

  amp1:k init 1         // Amplitude: 1, 0 to 1
  amp2:k init 0.5       // Amplitude: 2, 0 to 1
  amp3:k init 0.333333  // Amplitude: 3, 0 to 1
  amp4:k init 0.25      // Amplitude: 4, 0 to 1
  amp5:k init 0.2       // Amplitude: 5, 0 to 1
  amp6:k init 0.166667  // Amplitude: 6, 0 to 1
  amp7:k init 0.142857  // Amplitude: 7, 0 to 1
  amp8:k init 0.125     // Amplitude: 8, 0 to 1
  amp9:k init 0.111111  // Amplitude: 9, 0 to 1
  amp10:k init 0.1      // Amplitude: 10, 0 to 1
  amp11:k init 0.090909 // Amplitude: 11, 0 to 1
  amp12:k init 0.083333 // Amplitude: 12, 0 to 1

  factor1:k init 1      // Frequency factor: 1, 0 to 24
  factor2:k init 2      // Frequency factor: 2, 0 to 24
  factor3:k init 3      // Frequency factor: 3, 0 to 24
  factor4:k init 4      // Frequency factor: 4, 0 to 24
  factor5:k init 5      // Frequency factor: 5, 0 to 24
  factor6:k init 6      // Frequency factor: 6, 0 to 24
  factor7:k init 7      // Frequency factor: 7, 0 to 24
  factor8:k init 8      // Frequency factor: 8, 0 to 24
  factor9:k init 9      // Frequency factor: 9, 0 to 24
  factor10:k init 10    // Frequency factor: 10, 0 to 24
  factor11:k init 11    // Frequency factor: 11, 0 to 24
  factor12:k init 12    // Frequency factor: 12, 0 to 24

  freq:k = 440          // Base frequency, 100 to 1500
  freq = portk(freq, 0.02, i(freq)) // Smooth frequency values

  freq1:k = freq * factor1
  freq2:k = freq * factor2
  freq3:k = freq * factor3
  freq4:k = freq * factor4
  freq5:k = freq * factor5
  freq6:k = freq * factor6
  freq7:k = freq * factor7
  freq8:k = freq * factor8
  freq9:k = freq * factor9
  freq10:k = freq * factor10
  freq11:k = freq * factor11
  freq12:k = freq * factor12

  osc1:a = poscil3:a(amp1, freq1, 1, 0)
  osc2:a = poscil3:a(amp2, freq2, 1, 0)
  osc3:a = poscil3:a(amp3, freq3, 1, 0)
  osc4:a = poscil3:a(amp4, freq4, 1, 0)
  osc5:a = poscil3:a(amp5, freq5, 1, 0)
  osc6:a = poscil3:a(amp6, freq6, 1, 0)
  osc7:a = poscil3:a(amp7, freq7, 1, 0)
  osc8:a = poscil3:a(amp8, freq8, 1, 0)
  osc9:a = poscil3:a(amp9, freq9, 1, 0)
  osc10:a = poscil3:a(amp10, freq10, 1, 0)
  osc11:a = poscil3:a(amp11, freq11, 1, 0)
  osc12:a = poscil3:a(amp12, freq12, 1, 0)

  chnset freq1, "freq1"
  chnset freq2, "freq2"
  chnset freq3, "freq3"
  chnset freq4, "freq4"
  chnset freq5, "freq5"
  chnset freq6, "freq6"
  chnset freq7, "freq7"
  chnset freq8, "freq8"
  chnset freq9, "freq9"
  chnset freq10, "freq10"
  chnset freq11, "freq11"
  chnset freq12, "freq12"

  sig:a = osc1 + osc2 + osc3 + osc4 + osc5 + osc6 + osc7 + osc8 + osc9 + osc10 + osc11 + osc12

  level:k init 0.09     // Level, 0 to 0.5
  outs (sig * level) * 5.5, (sig * level) * 5.5
endin

instr 99                // Always on
  rel:k init -1
  rel init 0            // Partial relationship release, 0 to 4: all harmonics | even harmonics | inharmonic1 | inharmonic2 | inharmonic3
  freq:k init 440       // Base frequency, 100 to 1500

  trig:k = changed(rel)

  if trig == 1 then
  if rel == 0 then
  chnset k(1), "fac1"
  chnset k(2), "fac2"
  chnset k(3), "fac3"
  chnset k(4), "fac4"
  chnset k(5), "fac5"
  chnset k(6), "fac6"
  chnset k(7), "fac7"
  chnset k(8), "fac8"
  chnset k(9), "fac9"
  chnset k(10), "fac10"
  chnset k(11), "fac11"
  chnset k(12), "fac12"
  elseif rel == 1 then
  chnset k(1), "fac1"
  chnset k(3), "fac2"
  chnset k(5), "fac3"
  chnset k(7), "fac4"
  chnset k(9), "fac5"
  chnset k(11), "fac6"
  chnset k(13), "fac7"
  chnset k(15), "fac8"
  chnset k(17), "fac9"
  chnset k(19), "fac10"
  chnset k(21), "fac11"
  chnset k(23), "fac12"
  elseif rel == 2 then
  chnset k(1), "fac1"
  chnset k(1.22), "fac2"
  chnset k(1.3), "fac3"
  chnset k(1.35), "fac4"
  chnset k(1.45), "fac5"
  chnset k(1.64), "fac6"
  chnset k(1.7), "fac7"
  chnset k(1.78), "fac8"
  chnset k(1.79), "fac9"
  chnset k(1.81), "fac10"
  chnset k(1.91), "fac11"
  chnset k(1.98), "fac12"
  elseif rel == 3 then
  chnset k(1), "fac1"
  chnset k(2.22), "fac2"
  chnset k(3.3), "fac3"
  chnset k(4.35), "fac4"
  chnset k(5.45), "fac5"
  chnset k(6.64), "fac6"
  chnset k(7.7), "fac7"
  chnset k(8.78), "fac8"
  chnset k(9.79), "fac9"
  chnset k(10.81), "fac10"
  chnset k(11.91), "fac11"
  chnset k(12.98), "fac12"
  elseif rel == 4 then
  chnset k(1.02), "fac1"
  chnset k(1.05), "fac2"
  chnset k(1.12), "fac3"
  chnset k(1.14), "fac4"
  chnset k(1.19), "fac5"
  chnset k(1.21), "fac6"
  chnset k(1.26), "fac7"
  chnset k(1.29), "fac8"
  chnset k(1.32), "fac9"
  chnset k(1.35), "fac10"
  chnset k(1.36), "fac11"
  chnset k(1.39), "fac12"
  endif
  endif
endin

instr 100               // Set amplitude to 1 over partial number
  chnset 1 / 1, "amp1"
  chnset 1 / 2, "amp2"
  chnset 1 / 3, "amp3"
  chnset 1 / 4, "amp4"
  chnset 1 / 5, "amp5"
  chnset 1 / 6, "amp6"
  chnset 1 / 7, "amp7"
  chnset 1 / 8, "amp8"
  chnset 1 / 9, "amp9"
  chnset 1 / 10, "amp10"
  chnset 1 / 11, "amp11"
  chnset 1 / 12, "amp12"
  turnoff
endin
</CsInstruments>
<CsScore>
i 99 0 14

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 100 0 1
</CsScore>
</CsoundSynthesizer>
