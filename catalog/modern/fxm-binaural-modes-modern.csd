<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-binaural-modes-modern.csd: Modes in the Dark
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

seed 100

instr 30

  jito:k = jitter(4, 3, 6)
  jit:k = jito + 4
  jit2:k = jitter(10, 5, 6)
  // kjit2 = kjitu +10
  jiti:k = jitter(2, 1, 5)
  jit3:k = jiti + 2
  jitx:k = jitter(3, 0.5, 1)
  jit4:k = jitter(10, 2, 3)
  jit5:k = jitter(10, 5, 6)
  trig:k = metro(jit)

  // p4    p5    p6      p7    p8    p9     p10    p11    p12   p13   p14  p15    p16
  schedkwhen trig, 3 + jitx, 10, 1, 0, 15, 1000, 1800, 1000, 720, 70, 440, 882, 500, 500, jit2, jiti, jit4, jit5

endin

instr 1  // 2 modes excitator

  // idur    init  p3
  freq11:i = p4
  freq12:i = p5
  // iQ11    init p6
  // iQ12    init p7
  iamp:i = ampdb(p8)
  freq21:i = p9
  freq22:i = p10
  Q21:i = p11
  Q22:i = p12

  if p14 >= 1 then
  goto BOWED
  elseif p14 < 1 then
  goto STRIKED
  endif

STRIKED:
  kamp:k = linseg:k(0, 0.02, 1, 0.002, 0)
  lfc:k = linseg:k(0, 6, 2000, 0.002, 0)

  irand:i = random:i(1, 4)
  shock:a = rand:a(kamp * irand)
  // ashock butterlp ashocki, klfc
  // to simulate the shock between the excitator and the resonator
  // ashock  mpulse  2,0

  goto CONTINUE

BOWED:
  // ashock  mpulse  2,0
  kamp = linseg:k(0, 0.02, 1, 3, 1, 0.002, 0)
  lfc = linseg:k(0, 8, 2000, 0.002, 0)

  irand = random:i(1, 4)
  shocki:a = rand:a(kamp * irand)
  shock = butterlp(shocki, lfc)

  goto CONTINUE

CONTINUE:
  // ashock1, ashock2 ins
  // ashock limit ashock1, 1000, 3000

  // Genrate impulse

  exc1:a = mode(shock, freq11, 10000)
  exc1 = exc1 * iamp
  exc2:a = mode(shock, freq12, 10000)
  exc2 = exc2 * iamp
  exc3:a = mode(shock, 142.5, 1000)
  exc3 = (exc3 * iamp) * 0.2

  exc:a = (exc1 + exc2 + exc3) / 3

  // "Contact" condition : when aexc reaches 0, the excitator looses
  // contact with the resonator, and stops "pushing it"
  exc = limit:a(exc, 0, 3 * iamp)

  // 2modes resonator

  jit:k = jitter(0.3, 2, 3)
  lfoA:k = oscil:k(0.01, 0.3 + jit)
  lfoB:k = oscil:k(0.2, 1.5 + jit)

  res1:a = mode(exc, 142.5, 100)
  res2:a = mode(exc, 327.6, 100)
  res3:a = mode(exc, 820.9, 100)
  res4:a = mode(exc, 1307, 100)
  res5:a = mode(exc, 1890, 100)
  res6:a = mode(exc, 2518, 100)
  res7:a = mode(exc, 3198, 100)
  res8:a = mode(exc, 4408, 100)
  res9:a = mode(exc, 5413, 100)
  res10:a = mode(exc, 6126, 100)
  res11:a = mode(exc, 7443, 100)
  res12:a = mode(exc, 12615, 100)

  resA:a = ((res1) / 20) * (1 + lfoA)
  resB:a = ((res2 + res3 + res4) * 2) * (0.5 + lfoB)
  resC:a = ((res5 * 0.6 + res6 * 0.6 + res7 * 0.3 + res8 * 0.3) / 4) * (0.5 + lfoB)
  resD:a = ((res9 * 0.2 + res10 * 0.2 + res11 * 0.2 + res12 * 0.2) / 4) * (0.5 + lfoB)
  res:a = resA + resB + resC + resD

  // display aexc+ares,p3

  balenv:k = linseg:k(1, 4, 1, 1, 0)
  bal:a = oscil:a(3000, 440)

  sigu:a = (res) * 0.0005

  sig:a = clip(sigu, 1, 10000)

  // outs  asig*20,asig*20

  gsrc@global:a = sig * 20
  // outs ashock1*0.1, ashock1*0.1

  // simple path for source
  kx:k = p13
  ky:k = p15
  kz:k = p16

  // early reflections, room default 1
  earlyl:a, earlyr:a, rt60low:i, rt60high:i, mfp:i hrtfearly sig * 30, kx, ky, kz, 5, 1, 1, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 1

  // later reverb, uses outputs from above
  revl:a, revr:a, del:i hrtfreverb sig * 30, rt60low, rt60high, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 44100, mfp

  // delayed and scaled
  latel:a = delay(revl * 0.1, del)
  later:a = delay(revr * 0.1, del)

  outs (earlyl + latel) / 1092, (earlyr + later) / 1092

endin
</CsInstruments>
<CsScore>
// Play Instrument 1: a simple arpeggio

// I1 1 10 1000  1800  1000  720  70   440   882  500  500 2 1
// I1 2 10 1000  1800  1000  720  70   440   882  500  500 5 2
// I1 3 10 1000  1800  1000  720  70   440   882  500  500 10 1
// I1 4 10000 1000  1800  1000  720  70   440   882  500  500 15 2
// I1 9 10 1000  1800  1000  720  70   440   882  500  500 2 2
// I1 10 10 1000  1800  1000  720  70   440   882  500  500 5 2
// I1 11 10 1000  1800  1000  720  70   440   882  500  500 10 2
// I1 12 10000 1000  1800  1000  720  70   440   882  500  500 15 2

// I1 9 10000 1000  1800  1000  720  70   440   882  500  500
i 30 0 30
</CsScore>
</CsoundSynthesizer>
