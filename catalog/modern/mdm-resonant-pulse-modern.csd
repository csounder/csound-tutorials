<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-resonant-pulse-modern.csd: A Pulse with Four Resonators
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab4@global:i = ftgen(4, 0, 4096, 9, 1, 1, 90)  // COSINE
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1

  cps:i = cpsmidinn(p4)
  k1:k = expseg:k(0.0001, 0.03, 20000, 3, 0.001)  // env
  k25:k = linseg:k(1, 0.03, 1, 3, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, 3, 2)           // power to partials
  a1:a = gbuzz(k1, cps, k10, 0, 35, 4)
  a2:a = reson(a1, 500, 50, 1)                    // filt
  a3:a = reson(a2, 1500, 100, 1)                  // filt
  a4:a = reson(a3, 2500, 150, 1)                  // filt
  a5:a = reson(a4, 3500, 150, 1)                  // filt
  a6:a = balance(a5, a1)

  imax:i = 1 * p5 / 127
  gate:k = linenr:k(imax, 0, 0.5, 0.001)
  outall (a6 * gate) / 52852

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
