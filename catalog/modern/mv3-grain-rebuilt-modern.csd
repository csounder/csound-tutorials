<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-grain-rebuilt-modern.csd: A Granulator from timout and reinit
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.9.1 simple_grain_midi.csd

gifn@global:i = ftgen(1, 0, 1024, 10, 1)

seed 0

instr 1

  amp:i = 1 * p5 / 127
  freq:i = cpsmidinn(p4)

  grainrate:i = 0.01                // controller 1, .01 to 1
  time:k init 0.5                   // controller 2, 0 to 1
  dev:k = randomh:k(0, time, 10)    // crea variazioni ritmiche
  grainsize:k init 0.055            // controller 3, .01 to .1

play:
  timout 0, grainrate + i(dev), continua
  reinit play
continua:

  ktrigger:k = 1                    // zero bypassa,1 attiva
  insnum:k = 2                      // suona lo strumento numero 2
  when:k = 0                        // p2,inizio dell'evento

  schedwhen ktrigger, insnum, when, grainsize, amp, freq

endin

// signal generator

instr 2

  // modulazione FM
  mod:a = poscil:a(1000, p5 * 0.5, 1)
  a1:a = poscil:a(p4, p5 + mod, 1)  // oscillatore con frequenza random

  aclip:a = clip(a1 * 0.5, 0, 0.9)
  // random pan
  kpan:k = jspline:k(1, 1, 10)
  al:a, ar:a pan2 aclip, kpan, 2

  env:a = adsr:a(0.01, 0.6, 0.8, 0.1) // inviluppo

  outs (al * env) * 0.27, (ar * env) * 0.27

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
