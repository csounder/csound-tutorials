<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-simple-fm-synth-modern.csd: Two-Operator FM Synth
// Unknown author. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Make sure CsOptions are not ignored in the preferences,
// Otherwise Realtime MIDI input will not work.

instr 1                   // Simple two operator FM synth

  freq:i = cpsmidinn(p4)  // From cpsmidinn(p4) in the score or cps from MIDI note

  modfactor:k init 3.14   // Modulator: Frequency factor, 0 to 20
  modindex:k init 1.885   // Modulator: Index, 0 to 5
  // Mod envelope
  modatt:k init 0.220001  // Modulator: A, 1e-06 to 1
  moddec:k init 0.6       // Modulator: D, 1e-06 to 1
  modsus:k init 0.62      // Modulator: Modsus, 0 to 1
  modrel:k init 0.460001  // Modulator: R, 1e-06 to 1
  modenv:a = madsr:a(i(modatt), i(moddec), i(modsus), i(modrel))

  modfreq:k = modfactor * freq
  // Index = Am * fc/fm
  modamp:k = modindex * modfactor * freq
  // Modulator 2
  mod:a = poscil:a(modenv * modamp, modfreq, 1)

  // Carrier amp envelope
  aatt:k init 0.050001    // Carrier amplitude envelope: Attack, 1e-06 to 1
  adec:k init 0.110001    // Carrier amplitude envelope: Decay, 1e-06 to 1
  asus:k init 0.68        // Carrier amplitude envelope: Asus, 0 to 1
  arel:k init 0.460001    // Carrier amplitude envelope: Release, 1e-06 to 1
  env:a = madsr:a(i(aatt), i(adec), i(asus), i(arel))

  // Carrier
  aout:a = poscil:a(env, freq + mod, 1)

  // Output
  level:k init 0.212121   // Carrier amplitude envelope: R, 0 to 1

  outs aout * level, aout * level
endin

instr 98                  // Trigger instrument from button
  freq:k init 312.2       // Frequency, 20 to 2000
  event "i", 1, 0, p3, freq
  turnoff
endin

instr 99                  // Always on instrument
  // This instrument updates the modulator's frequencies
  // which depend on the base frequency and the freq.
  // factors.
  freq:k init 312.2       // Frequency, 20 to 2000
  modfactor:k init 3.14   // Modulator: Frequency factor, 0 to 20

  // Display spectrum
  outl:a, outr:a monitor

  // Turn on or off according to checkbox

  kon:k init 0            // On, 0 to 1
  trig:k = changed(kon)

  if trig == 1 then
  if kon == 1 then
  event "i", 1, 0, -1, freq
  elseif kon == 0 then
  turnoff2 1, 0, 1
  endif
  endif

endin

instr setup

  turnoff
endin
</CsInstruments>
<CsScore>
i 99      0   14
i "setup" 0.5 0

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

i 98 0 3
</CsScore>
</CsoundSynthesizer>
