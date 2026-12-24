<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-waveshape-synth-modern.csd: Nonlinear Distortion: Seven Methods
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 16385, "tanh", -157, 157)
Tab3@global:i = ftgen(3, 0, 8193, 4, 2, 1)
Tab4@global:i = ftgen(4, 0, 16385, -12, 50)
Tab5@global:i = ftgen(5, 0, 131072, "exp", 0, -50, 1)

// massign 1, 1

// massign 1, 2

// massign 1, 3

// massign 1, 4

// massign 1, 5

// massign 1, 6

// massign 1, 7

opcode Blp(ka:k, kf:k, kh:k, itb:i):a
  setksmps 1
  kn:k = int(sr / (2 * kf))
  kn = int((kh > kn ? kn : kh))
  kph:k = phasor:k(kf / 2)
  den:k = tablei:k(kph, itb, 1)
  if den != 0 then
  num:k = tablei:k(kph * (2 * kn + 1), itb, 1, 0, 1)
  sig:a = (ka / (2 * kn)) * (num / den - 1)
  else
  sig = ka
  endif
  xout sig
endop

opcode Blsum(ka:k, kw:k, kt:k, kk:k, itb:i):a
  kn:k = int(((sr / 2) - kw) / kt)
  phw:a = phasor:a(kw)
  pht:a = phasor:a(kt)
  sin1:a = tablei:a(phw, itb, 1)
  sin2:a = tablei:a(phw - pht, itb, 1, 0, 1)
  sin3:a = tablei:a(phw + (kn + 1) * pht, itb, 1, 0, 1)
  sin4:a = tablei:a(phw + kn * pht, itb, 1, 0, 1)
  acos:a = tablei:a(pht, itb, 1, 0.25, 1)
  kpw:k = pow:k(kk, kn + 1)
  ksq:k = kk * kk
  den:a = (1 - 2 * kk * acos + ksq)
  sig:a = (sin1 - kk * sin2 - kpw * (sin3 - kk * sin4)) / den
  norm:k = sqrt((1 - ksq) / (1 - kpw * kpw))
  xout sig * ka * norm

endop

opcode NBlsum(ka:k, kw:k, kt:k, kk:k, itb:i):a
  phw:a = phasor:a(kw)
  pht:a = phasor:a(kt)
  sin1:a = tablei:a(phw, itb, 1)
  sin2:a = tablei:a(phw - pht, itb, 1, 0, 1)
  acos:a = tablei:a(pht, itb, 1, 0.25, 1)
  ksq:k = kk * kk
  sig:a = (sin1 - kk * sin2) / (1 - 2 * kk * acos + ksq)
  norm:k = sqrt(1 - ksq)
  xout sig * ka * norm
endop

opcode Waveshape(amp:k, kf:k, ndx:k, isin:i, itf:i, igf:i):a
  asin:a = oscili:a(0.5 * ndx, kf, isin)
  wsh:a = tablei:a(asin, itf, 1, 0.5)
  scl:k = tablei:k(ndx, igf, 1)
  xout wsh * amp * scl
endop

opcode Sawtooth(amp:k, kf:k, ndx:k, isin:i, itf:i, igf:i):a
  mod:a = oscili:a(1, kf, 1, 0.25)
  asq:a = Waveshape(amp * 0.5, kf, ndx, isin, itf, igf)
  xout asq * (mod + 1)
endop

opcode Asfm(amp:k, kfc:k, kfm:k, knx:k, kR:k, ifn:i, fn2:i):a
  ndx:k = knx * (kR + 1 / kR) * 0.5
  ndx2:k = knx * (kR - 1 / kR) * 0.5
  afm:a = oscili:a(ndx / (2 * 3.1415927), kfm, ifn)
  aph:a = phasor:a(kfc)
  afc:a = tablei:a(aph + afm, ifn, 1, 0, 1)
  mod:a = oscili:a(ndx2, kfm, ifn, 0.25)
  aexp:a = tablei:a((abs(ndx2) - mod) / 50, fn2, 1)
  xout amp * afc * aexp // exp(amod - abs(kndx2/2))
endop

opcode Func(sig:a):a
  xout 1 / (1 + sig^2)
endop

opcode PAF(amp:k, kfo:k, kfc:k, kfsh:k, kbw:k, itb:i):a
  kn:k = int(kfc / kfo)
  ka:k = (kfc - kfsh - kn * kfo) / kfo
  kg:k = exp(-kfo / kbw)
  afsh:a = phasor:a(kfsh)
  aphs:a = phasor:a(kfo / 2)
  a1:a = tablei:a(2 * aphs * kn + afsh, 1, 1, 0.25, 1)
  a2:a = tablei:a(2 * aphs * (kn + 1) + afsh, 1, 1, 0.25, 1)
  asin:a = tablei:a(aphs, 1, 1, 0, 1)
  mod:a = Func(2 * sqrt(kg) * asin / (1 - kg))
  scl:k = (1 + kg) / (1 - kg)
  car:a = ka * a2 + (1 - ka) * a1
  sig:a = scl * mod * car
  xout sig * amp
endop

opcode ModFM(amp:k, kfc:k, kfm:k, ndx:k, isin:i, iexp:i, imx:i):a
  car:a = oscili:a(amp, kfc, isin, 0.25)
  acos:a = oscili:a(1, kfm, isin, 0.25)
  mod:a = table:a(-ndx * (acos - 1) / imx, iexp, 1)
  xout car * mod
endop

instr 1             // MIDI channel 1, bandlimited pulse

  kfr:k = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  kh:k init 1       // controller 1, 1 to 100

  sig:a = Blp(amp, kfr, kh, 1)
  aout:a = linenr:a(sig * 0.2, 0.01, 0.1, 0.01)
  outall aout
endin

instr 2             // MIDI channel 2, bandlimited DSF

  kfr:k = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  kk:k = 0.001      // controller 1, 0.001 to 0.999
  kra:k init 1.25   // controller 2, 0.5 to 2
  kk = port(kk, 0.01)
  sig:a = Blsum(amp, kfr, kfr / kra, kk, 1)
  aout:a = linenr:a(sig * 0.2, 0.01, 0.1, 0.01)
  outall aout
endin

instr 3             // MIDI channel 3, non-bandlimited DSF

  kfr:k = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  kk:k = 0.001      // controller 1, 0.001 to 0.99
  kra:k init 0.625  // controller 2, 0.25 to 1

  kk = port(kk, 0.01)
  sig:a = NBlsum(amp, kfr, kfr / kra, kk, 1)
  aout:a = linenr:a(sig * 0.2, 0.01, 0.1, 0.01)
  outall aout

endin

instr 4             // MIDI channel 4, waveshaping (saw & square)

  kfr:k = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  kk:k = 0.001      // controller 1, 0.001 to 0.99
  kra:k init 0.5    // controller 2, 0 to 1

  kk = port(kk, 0.01)
  sig1:a = Sawtooth(amp, kfr, kk, 1, 2, 3)
  sig2:a = Waveshape(amp, kfr, kk, 1, 2, 3)
  aout:a = linenr:a((kra * sig1 + (1 - kra) * sig2) * 0.2, 0.01, 0.1, 0.01)
  outall aout
endin

instr 5             // MIDI channel 5, Asymmetric FM

  kfr:k = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  kk:k = 0          // controller 1, 0 to 15
  kra:k init 1.5    // controller 2, 1 to 2
  kR:k = 1.25       // controller 3, 0.5 to 2

  kk = port(kk, 0.01)
  kR = port(kR, 0.01)
  sig:a = Asfm(amp, kfr, kfr / kra, kk, kR, 1, 5)
  aout:a = linenr:a(sig * 0.2, 0.01, 0.1, 0.01)
  outall aout
endin

instr 6             // MIDI channel 6, PAF

  kfr:k = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  kQ:k = 1          // controller 1, 1 to 10
  kfor:k init 1850  // controller 2, 900 to 2800
  ksh:k = 50        // controller 3, 0 to 100

  kQ = port(kQ, 0.01)
  ksh = port(ksh, 0.01)
  sig:a = PAF(amp, kfr, kfor, ksh, kfor / kQ, 1)
  aout:a = linenr:a(sig * 0.05, 0.01, 0.1, 0.01)
  outall aout
endin

instr 7             // MIDI channel 7, Modified FM

  kfr:k = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  kk:k = 0          // controller 1, 0 to 25
  kra:k init 0.625  // controller 2, 0.25 to 1

  kk = port(kk, 0.01)
  sig:a = ModFM(amp, kfr, kfr / kra, kk, 1, 5, 50)
  aout:a = linenr:a(sig * 0.2, 0.01, 0.1, 0.01)
  outall aout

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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
