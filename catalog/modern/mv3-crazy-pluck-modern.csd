<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-crazy-pluck-modern.csd: Crazy Pluck
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Giorgio Zucco (2012)

instr 1

  gamp@global:i = ampmidi(1)           // controllo midi
  gfreq@global:i = cpsmidi()

  nstrument:i = 10                     // strumento da controllare
  num:i = 1                            // per attivare la sezione loop
  idelay:i = 0
  number:i = 10                        // Event number, 1 to 50
  dur:i = 2                            // durata evento
  ratio:i = 1                          // Ratio, 1 to 1.2
  time:i = 0.1                         // Time, 0.001 to 0.1
  rndtime:i = 0                        // Random, 0.001 to 0.1

loop:                                  // inizia la sezione da reiterare

  gfreq = gfreq * ratio                // pitch controllato da slider 1
  idelay = idelay + time + rnd(rndtime) // delay controllato da slider 2 e 3

  event_i "i", nstrument, idelay, dur, gamp, gfreq, abs(number)

  loop_le num, 1, abs(number), loop    // ripete il processo per 20 istanze (inumber)

endin

instr 10

  a1:a = pluck((p4 * 1 - p6) / p6, p5, p5, 0, 1)

  aout:a = clip(a1, 0, 0.9)

  env:k = adsr:k(0.01, 0.5, 0.2, 0.1)  // inviluppo

  outs (aout * env) * 0.18, (aout * env) * 0.18

endin
</CsInstruments>
<CsScore>
// i1 0 36000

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
