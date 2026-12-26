<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-additive-synth-modern.csd: Additive Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, -7, -2, .9, .8, .7, .6, .5, .4, .3, .2)  // ampiezze parziali
Tab3@global:i = ftgen(3, 0, -7, -2, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7)  // parziali
Tab4@global:i = ftgen(4, 0, -7, -2, 1, 2, 3, 4, 5, 6, 7, 8)
Tab5@global:i = ftgen(5, 0, -7, -2, 1, 1.2, 1.4, 1.6, 1.8, 2, 2.4, 2.6)
Tab6@global:i = ftgen(6, 0, -7, -2, 1, 2, 4, 5, 7, 8, 10, 11)
Tab7@global:i = ftgen(7, 0, -7, -2, 1, 1.3, 1.5, 1.7, 1.9, 2.11, 3.13, 4.15)
Tab8@global:i = ftgen(8, 0, -7, -2, 1, 1, 3, 5, 7, 9, 11, 13)

// Author: Giorgio Zucco (2012)
grev@global:a init 0

instr 1

  // channel
  speed:k init 2                                 // Speed, 1 to 10
  semi1:k init 0                                 // Semitones, -12 to 12
  ktable:k init 4                                // Partials, 3 to 8
  att:i = 0.5                                    // ADSR amplitude: Attack, 0.01 to 3
  dec:i = 0.5                                    // ADSR amplitude: Decay, 0 to 1
  sus:i = 0.8                                    // ADSR amplitude: Sustain, 0 to 1
  rel:i = 0.2                                    // ADSR amplitude: Release, 0.01 to 3
  lfoamp:k init 0                                // LFO amplitude, 0 to 20
  lforate:k init 0                               // LFO rate, 0 to 20
  cutoff:k init 1000                             // Filter/reverb: Cutoff, 200 to 8000

  // midi
  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0                                  // pitch bend
  basefreq:k = cpsmidinn(midinn + bend + int(semi1)) // controllo midi

  // vibrato
  klfo:k = vibr(lfoamp, lforate, 1)

  // additive
  partial:k init 3
  amptab:i = 2                                   // tabella ampiezze
  partial = int(ktable)                          // tabella parziali

  trig:k = changed(partial)
  if trig=1 then
  reinit play
  endif
play:

  k1:k = randomh:k(1, 7, speed)                  // indice della tabella letto in modo casuale
  k2:k = randomh:k(1, 7, speed - 0.9)            // simile ad un arpeggio di armonici con rate indipendente
  k3:k = randomh:k(1, 7, speed - 0.8)
  k4:k = randomh:k(1, 7, speed - 0.7)
  k5:k = randomh:k(1, 7, speed - 0.6)
  k6:k = randomh:k(1, 7, speed - 0.5)
  k7:k = randomh:k(1, 7, speed - 0.4)

  // tabella delle parziali
  freqtable1:k = table:k(k1, i(partial))
  freqtable2:k = table:k(k2, i(partial))
  freqtable3:k = table:k(k3, i(partial))
  freqtable4:k = table:k(k4, i(partial))
  freqtable5:k = table:k(k5, i(partial))
  freqtable6:k = table:k(k6, i(partial))
  freqtable7:k = table:k(k7, i(partial))

  // tabella ampiezze
  amptable1:i = table:i(1, amptab)
  amptable2:i = table:i(2, amptab)
  amptable3:i = table:i(3, amptab)
  amptable4:i = table:i(4, amptab)
  amptable5:i = table:i(5, amptab)
  amptable6:i = table:i(6, amptab)
  amptable7:i = table:i(7, amptab)

  // otto oscillatori
  a1:a = poscil:a(amp * 2, (basefreq + klfo), 1) // frequenza fondamentale
  a2:a = poscil:a(amp * amptable1, ((basefreq + klfo) + klfo) * freqtable1, 1)
  a3:a = poscil:a(amp * amptable2, (basefreq + klfo) * freqtable2, 1)
  a4:a = poscil:a(amp * amptable3, (basefreq + klfo) * freqtable3, 1)
  a5:a = poscil:a(amp * amptable4, (basefreq + klfo) * freqtable4, 1)
  a6:a = poscil:a(amp * amptable5, (basefreq + klfo) * freqtable5, 1)
  a7:a = poscil:a(amp * amptable6, (basefreq + klfo) * freqtable6, 1)
  a8:a = poscil:a(amp * amptable7, (basefreq + klfo) * freqtable7, 1)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8) // somma degli oscillatori

  filt:a = clfilt(asum / 8, cutoff, 0, 4)
  aout:a = clip(filt, 0, 0dbfs)
  env:k = mxadsr:k(att, dec, sus, rel)

  outs (aout * env) * 0.67, (aout * env) * 0.67  // uscita con inviluppo
  vincr grev, aout * env

endin

instr 3                                          // reverb
  trig:k init 0                                  // Filter/reverb: On
  level:k init 0.7                               // Filter/reverb: Level, 0 to 1
  size:k init 0.8                                // Filter/reverb: Size, 0.1 to 0.99
  if trig=1 then

  al:a, ar:a reverbsc grev, grev, size, 16000, sr, 0
  dc1:a = dcblock2(al)
  dc2:a = dcblock2(ar)
  pan1:k = randomi:k(0, 1, 4)
  kpan2:k = randomi:k(0, 1, 8)
  out1:a, out2:a pan2 dc1, pan1
  out3:a, out4:a pan2 dc2, 1 - kpan2
  sum1:a = (out1 + out2) * level
  sum2:a = (out3 + out4) * level
  else
  sum1 = 0
  sum2 = 0
  endif

  outs sum1 * 0.67, sum2 * 0.67
  clear grev
endin
</CsInstruments>
<CsScore>
i 3 0 14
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
</CsScore>
</CsoundSynthesizer>
