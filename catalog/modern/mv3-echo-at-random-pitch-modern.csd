<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-echo-at-random-pitch-modern.csd: Each Key Starts Its Own Echoes
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.4.8_midi_delay

gifn@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1

  gamp@global:i = 0.2 * p5 / 127
  gfreq@global:i = cpsmidinn(p4)
  dur:i = 2        // durata di ogni evento

  // random pitch (positivo e negativo tra -10 e 10)
  devpitch1:i = gfreq + birnd(10)
  devpitch2:i = gfreq + birnd(10)
  devpitch3:i = gfreq + birnd(10)
  devpitch4:i = gfreq + birnd(10)
  devpitch5:i = gfreq + birnd(10)
  devpitch6:i = gfreq + birnd(10)
  devpitch7:i = gfreq + birnd(10)

  // random delay (range tra 0 e 1)
  idelay1:i = 0
  delay2:i = rnd(1)
  delay3:i = rnd(1)
  delay4:i = rnd(1)
  delay5:i = rnd(1)
  delay6:i = rnd(1)
  delay7:i = rnd(1)
  delay8:i = rnd(1)

  nstrument:i = 2  // controlla strumento 2

  // quattro istanze di "instr 2" con trasposizioni e ritardi
  event_i "i", nstrument, idelay1, dur, gamp, gfreq
  event_i "i", nstrument, delay2, dur, gamp, devpitch1
  event_i "i", nstrument, delay3, dur, gamp, devpitch2
  event_i "i", nstrument, delay4, dur, gamp, devpitch3
  event_i "i", nstrument, delay5, dur, gamp, devpitch4
  event_i "i", nstrument, delay6, dur, gamp, devpitch5
  event_i "i", nstrument, delay7, dur, gamp, devpitch6
  event_i "i", nstrument, delay8, dur, gamp, devpitch7

endin

instr 2            // corda pizzicata

  a1:a = pluck(p4, p5, i(gfreq), 0, 1)
  rel:i = 2
  env:k = mxadsr:k(0.01, 0.8, 0.4, 1)
  outs (a1 * env) * 2.5, (a1 * env) * 2.5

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
