<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-high-q-resonator-modern.csd: High Q Resonator
// Joel Ross. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode highQreson(ain:a, Tao:k, fco:k):a
  setksmps 1
  aout:a init 0
  ax:a init 0
  ay:a init 0

  theta:k = (2 * 3.1415927 * fco) / sr
  kr1:k = exp(-1 / (Tao * sr))
  kx1:k = cos(theta) * kr1
  ky1:k = sin(theta) * kr1

  ax_:a = ax
  ax = (kx1 * ax) - (ky1 * ay) + ain
  ay = (ky1 * ax_) + (kx1 * ay)
  aout = ax

  xout aout
endop

gverb@global:a init 0

instr highQResonator
  ap:a = mpulse(0.5, 0)
  a1:a = highQreson(ap, 0.25, p4)
  outs a1, a1
endin

instr dustyResonator
  ap:a = dust:a(0.1, 30)
  a1:a = highQreson(ap, 0.15, p4)
  outs a1, a1
endin

instr oscillator
  ap:a = mpulse(0.5, 0)
  env:k = madsr:k(0.1, 0.2, 0.6, 0.4)
  a1:a = highQreson(ap, 1e6, p4)
  a1 *= env
  outs a1, a1
endin

instr resonatorBank1
  ap:a = mpulse(0.5, 0)
  ampenv:k = madsr:k(0.01, 0.2, 0.6, 0.4)
  env:k init 1
  DecayTime:i = 1
  a1:a = highQreson(ap, DecayTime, p4 * 1 * env)
  a2:a = highQreson(ap, DecayTime * 0.8, p4 * 3 * env)
  a3:a = highQreson(ap, DecayTime * 0.4, p4 * 5 * env)
  a4:a = highQreson(ap, DecayTime * 0.3, p4 * 7 * env)
  a5:a = highQreson(ap, DecayTime * 0.2, p4 * 9 * env)
  a6:a = highQreson(ap, DecayTime * 0.1, p4 * 11 * env)
  aout:a = (a1 + a2 + a3 + a4 + a5 + a6) * ampenv * (0.1667)
  gverb += aout * 0.3
  outs aout, aout
endin

instr resonatorBank2
  ap:a = noise(0.005, 0)
  ampenv:k = madsr:k(0.01, 0.2, 0.6, 0.4)
  env:k init 1
  DecayTime:i = 1
  a1:a = highQreson(ap, DecayTime, p4 * 1 * env)
  a2:a = highQreson(ap, DecayTime * 0.8, p4 * 3 * env)
  a3:a = highQreson(ap, DecayTime * 0.5, p4 * 5 * env)
  a4:a = highQreson(ap, DecayTime * 0.4, p4 * 7 * env)
  a5:a = highQreson(ap, DecayTime * 0.3, p4 * 9 * env)
  a6:a = highQreson(ap, DecayTime * 0.2, p4 * 11 * env)
  aout:a = (a1 + a2 + a3 + a4 + a5 + a6) * ampenv * (0.1667)
  gverb += aout * 0.3
  outs aout, aout
endin

instr harmonicArp
  avco:a = vco2(0.01, 50)
  avco = moogladder2(avco, 3000, 0.1)
  env:k = linseg:k(1.3, p3, 2)
  ampenv:k = madsr:k(4, 0.1, 1, 0.4)
  DecayTime:i = 0.02
  a1:a = highQreson(avco, DecayTime, p4 * 1 * env)
  a2:a = highQreson(avco, DecayTime, p4 * 2 * env)
  a3:a = highQreson(avco, DecayTime, p4 * 3 * env)
  a4:a = highQreson(avco, DecayTime, p4 * 4 * env)
  a5:a = highQreson(avco, DecayTime, p4 * 5 * env)
  a6:a = highQreson(avco, DecayTime, p4 * 6 * env)
  aout:a = (a1 + a2 + a3 + a4 + a5 + a6) * ampenv * 0.3
  aout = tanh:a(aout)
  gverb += aout * 0.3
  outs aout, aout
endin

instr reverb
  del:a init 0
  ain:a = gverb
  leftout:a, rightout:a reverbsc ain, ain, 0.91, 12000
  outs leftout, rightout
  gverb = 0
endin
</CsInstruments>
<CsScore>
// the author's three sections, one after the other

// it's basically a damped resonator
i "highQResonator" 0 1 220

// putting some 'dust' through it
i "dustyResonator" 2 2 300

// with a large time-constant it becomes an oscillator
i "oscillator" 4 3 440

// It works for a modal synthesis type use
i "resonatorBank1" 8  5 50
i "resonatorBank1" 10 5 100
i "resonatorBank1" 12 5 150

// and some slightly more interesting effects...
i "resonatorBank2" 18 5  50
i "resonatorBank2" 20 5  125
i "harmonicArp"    22 12 100
i "resonatorBank2" 25 5  50
i "resonatorBank2" 28 5  180
i "reverb"         0  40
e
</CsScore>
</CsoundSynthesizer>
