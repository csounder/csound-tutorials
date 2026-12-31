<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-200-oscillators-modern.csd: From One Oscillator to Two Hundred
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.3.24_200oscil

seed 0                            // global random,genera valori diversi ad ogni play del file

instr 1

  nstrument:i = 2
  num:i = 1

loop:

  amp:i = random:i(0.1, 0.6)      // valori per ampiezza

  freq:i = random:i(100, 12000)   // valori per frequenza

  number:i = p4                   // numero di oscillatori

  rate:i = random:i(0.1, 20)      // velocitâ¡ melodia

  event_i "i", nstrument, 0, p3, amp / (p4 * 0.3), freq, rate
  loop_lt num, 1, number, loop

endin

instr 2                           // generatore di sintesi additiva

  freq:k = randomh:k(60, p5, p6)  // melodia random
  a1:a = poscil:a(p4, freq, 1)    // genera un banco di oscillatori

  kpan:k = randomi:k(0, 1, 4)
  al:a, ar:a pan2 a1, kpan

  env:k = linseg:k(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0) // inviluppo declick
  outs ((al * env) * 0.73)*0.55, ((ar * env) * 0.73)*0.55

endin
</CsInstruments>
<CsScore>
// p4 = numero di oscillatori

i 1 0 10 1
s
i 1 0 10 10
s
i 1 0 10 20
s
i 1 0 10 30
s
i 1 0 10 40
s
i 1 0 10 50
s
s
s
</CsScore>
</CsoundSynthesizer>
