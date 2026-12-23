<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-analog3-modern.csd: Resonant Low-Pass after Dattorro
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1                // peaking 12db/oct. LPF (analog lowpass)
  setksmps 1
  // based on jon dattorio / jaes vol.45 n.9 sept 1997
  // ported to csound by josep m comajuncosas / oct.98
  // note : apparently the cutoff and the resonance
  // are not decoupled (nor tuned in fact) at all...
  // use them *empyrically

  bound:i = 10000
  maxamp:i = 0.305
  freq:k init 150
  amp:k = linen:k(1, 0.01, p3, 0.1)
  pulse1:a = buzz(amp, freq, bound / freq, 1)
  saw:a = filter2:a(pulse1, 1, 1, 1, -0.99)

  // the filter itself
  i2pidsr:i = 2 * 3.14159265359 / sr

  // freq. cutoff
  fco:k = expseg:k(20, 0.2, 8000, p3 - 0.2, 20)
  fcon:k = fco * i2pidsr
  kfc:k = 2 * sin(fcon / 2)

  // q (resonance) : stability guaranteed for kqc in [0,1]
  // though you can try to go further (>1) at your own risk
  kqc:k = p4

  ay4:a init 0
  ay5:a init 0
  ay7:a init 0
  ay8:a init 0

  ax:a = saw / 2
  ay1:a = ax - ay5 - ay7
  ay2:a = kfc * ay1
  ay3:a = ay2 + ay4
  ay4 = delay1(ay3)
  ay5 = ay4 * kqc
  ay6:a = ay5 * kfc
  ay7 = ay6 + ay8
  ay8 = delay1(ay7)
  ay9:a = ay8 * 2

  // compression to allow a wider range for q
  // be careful, it acts also as a distorter! ;-)
  // out       tanh(ay9)*imaxamp
  outall ay9 * maxamp  // skip compression
endin

instr 2                // peaking 24db/oct. LPF (analog lowpass)
  setksmps 1
  // like instr 1, but 2 cascaded filter units here
  // based on jon dattorio / jaes vol.45 n.9 sept 1997
  // ported to csound by josep m comajuncosas / oct.98
  // note : apparently the cutoff and the resonance
  // are not decoupled (nor tuned in fact) at all...
  // use them *empyrically

  bound:i = 10000
  maxamp:i = 0.305
  freq:k init 150

  amp:k = linen:k(1, 0.01, p3, 0.1)
  pulse1:a = buzz(amp, freq, bound / freq, 1)
  saw:a = filter2:a(pulse1, 1, 1, 1, -0.99)

  // the filter itself
  i2pidsr:i = 2 * 3.14159265359 / sr

  // freq. cutoff
  fco:k = expseg:k(20, 0.2, 8000, p3 - 0.2, 20)
  fcon:k = fco * i2pidsr
  kfc:k = 2 * sin(fcon / 2)

  // q (resonance) : stability guaranteed for kqc in [0,1]
  // though you can try to go further (>1) at your own risk
  kqc:k = p4

  ay4:a init 0
  ay5:a init 0
  ay7:a init 0
  ay8:a init 0

  ax:a = saw / 2
  ay1:a = ax - ay5 - ay7
  ay2:a = kfc * ay1
  ay3:a = ay2 + ay4
  ay4 = delay1(ay3)
  ay5 = ay4 * kqc
  ay6:a = ay5 * kfc
  ay7 = ay6 + ay8
  ay8 = delay1(ay7)

  y14:a init 0
  y15:a init 0
  y17:a init 0
  y18:a init 0

  ax2:a = ay8
  y11:a = ax2 - y15 - y17
  y12:a = kfc * y11
  y13:a = ay2 + y14
  y14 = delay1(y13)
  y15 = y14 * kqc
  y16:a = y15 * kfc
  y17 = y16 + y18
  y18 = delay1(y17)
  y19:a = y18 * 2

  // compression to allow a wider range for q
  // be careful, it acts also as a distorter! ;-)
  // out       tanh(ay19)*imaxamp
  outall y19 * maxamp  // skip compression
endin
</CsInstruments>
<CsScore>
// p4 is the resonance control (0 to 1)
i 1 0 2 .09
i 1 2 2 .3
i 1 4 2 .65
i 1 6 2 1.1
s
i 2 0 2 .09
i 2 2 2 .3
i 2 4 2 .65
i 2 6 2 1.1
e
</CsScore>
</CsoundSynthesizer>
