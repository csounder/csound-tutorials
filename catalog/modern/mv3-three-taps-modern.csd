<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-three-taps-modern.csd: Three Echoes that Wander
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Cap.12.2_multitap

instr 1

  a1:a = diskin2:a("guitar.wav", 1, 0, 1)

  time:i = 0.2
  igain:i = 0.5
  time2:i = 0.4
  gain2:i = 0.5
  time3:i = 0.6
  gain3:i = 0.5

  mtap:a = multitap(a1, time, igain, time2, gain2, time3, gain3)

  kpan:k = randomi:k(0, 1, 1)              // random pan
  aL:a, aR:a pan2 mtap, kpan

  outs (a1 + aL) * 0.82, (a1 + aR) * 0.82  // segnale originale+ritardi

endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
