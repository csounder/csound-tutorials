<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-ephasor-modern.csd: A Formant from a Phasor
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:i = p4
  ifr:i = p5
  kfr:k = expon:k(ifr, p3, 2 * ifr)

  kfc:k = expon:k(2000, p3, 4000)
  kq:k = 10
  kbw:k = kfc / kq
  kR:k = 1 - 3.1415927 * (kbw / sr)

  k1:k = kfc / kfr
  kn:k = int(k1)
  k1 = k1 - kn

  mod:a, aph:a ephasor kfr, kR
  osc1:a = table:a(aph * kn, -1, 1, 0, 1)
  osc2:a = table:a(aph * (kn + 1), -1, 1, 0, 1)

  sig:a = amp * (osc1 * (1 - k1) + osc2 * k1) * mod
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 10 0.5 220

e
</CsScore>
</CsoundSynthesizer>
