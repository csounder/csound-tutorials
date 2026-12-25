<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-dark-side-modern.csd: The Noise from On It's Dark Side
// John ffitch. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gaa@global:a init 0.

// ;; Basic gendy sound with cubic interpolation to remove buzz

instr 1, 2, 3, 4
  pos:k init p6
  // ; position takes a random walk
  rate:k init 0.5
  pos += birnd(rate)
  if (pos < 0) then
  pos += 360
  endif
  if pos > 360 then
  pos -= 360
  endif
  // ;kenv   linseg  0, 0.2, 1, p3, 1
  // ;printk2 kpos
  // ; move from chaos to something like coherence and back
  kk:k = linseg:k(0.1, 2 * p3 / 5, 1, p3 / 5, 1, 2 * p3 / 5, 0.1)
  // ; limits to frq
  lower:i = cpspch(p4)
  upper:i = cpspch(p5)
  aout:a = gendyc:a(0.05, 1, 1, 1, 1, lower / kk, upper * kk, 0.8, 0.4)
  // ; and output via HRTF
  al:a, ar:a hrtfmove2 aout, pos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
  outs al * 0.41, ar * 0.41
endin

instr 5
  pos:k init 0
  amp:k init 0.2
  amp += birnd(0.0005)  // birnd(0.001)
  pos += birnd(0.2)
  kk:k = linseg:k(1, 3 * p3 / 5, 1, 2 * p3 / 5, 0.1)
  lower:i = cpspch(p4)
  upper:i = cpspch(p5)
  aout:a = gendyc:a(amp, 1, 1, 1, 1, lower / kk, upper * kk, 0.8, 0.4)
  al:a, ar:a hrtfmove2 aout / 45, pos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
  outs al * 0.41, ar * 0.41
endin

instr 6
  pos:k init p6
  // ; position takes a random walk
  rate:k = line:k(0.3, p3, 1)
  pos += birnd(rate)
  if (pos < 0) then
  pos += 360
  endif
  if pos > 360 then
  pos -= 360
  endif
  // ;printk2 kpos
  // ; move from  coherence to chaos
  kk:k = line:k(1, p3, p8)
  // ; limits to frq
  lower:i = cpspch(p4)
  upper:i = cpspch(p5)
  aout:a = gendyc:a(0.05, 1, 1, 1, 1, lower / kk, upper * kk, 0.5, 0.4)
  // ; and output via HRTF or ambisonics
  aout = aout * p7
  al:a, ar:a hrtfmove2 aout, pos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
  outs al * 0.41, ar * 0.41
  gaa += aout           // May use later
endin

instr 7
  env:a = line:a(0, p3, 2)
  sig:a = oscil3:a(env, cpspch(6.0))
  al:a, ar:a hrtfmove2 sig, 45, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
  outs al * 0.41, ar * 0.41
endin

instr 8
  pos:k init p6
  // ; position takes a random walk
  rate:k = line:k(0.3, p3 * 6, 1)
  pos += birnd(rate)
  if (pos < 0) then
  pos += 360
  endif
  if pos > 360 then
  pos -= 360
  endif
  // ;printk2 kpos
  // ; move from  coherence to chaos
  kk:k = line:k(1, 6 * p3, p8)
  // ; limits to frq
  lower:i = cpspch(p4)
  upper:i = cpspch(p5)
  aout:a = gendyc:a(0.05, 1, 1, 1, 1, lower / kk, upper * kk, 0.5, 0.4)
  // ; and output via HRTF or ambisonics
  aout = aout * p7
  al:a, ar:a hrtfmove2 aout, pos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
  outs al * 0.41, ar * 0.41
  gaa += aout           // May use later
endin

instr 10

  kmin:k init 100
  kmax:k init 0

  pos:k init 0
  rate:k init 0.1
  pos += birnd(rate)
  env:k = linseg:k(0, 1, 1, p3 - 4, 1, 3, 0)
  kk:k = gendy:k(100, 1, 1, 1, 1, cpspch(9), cpspch(9), 0.5, 0.5)
  kk = abs(kk * 100)

  if kmin > kk then
  kmin = kk
  // ;printk2 kmin
  endif
  if kmax < kk then
  kmax = kk
  // ;printk2 kmax
  endif
  // ;printk2 kk

  att:i = 0.2 + birnd(0.005)
  datt:i = 0.5 + birnd(0.05)
  jet:i = 0.31 + birnd(0.02)
  a1:a = wgflute(0.3, kk + 50, jet, att, datt, 0.2, 6, 0.04, -1)
  al:a, ar:a hrtfmove2 env * a1, pos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
  outs al * 0.41, ar * 0.41
endin

// ;; Reverb?

instr 100
  gaa = 0
endin

instr 101
  exitnow
endin
</CsInstruments>
<CsScore>
// an excerpt: the sections follow each other more quickly than in the piece
i 7  0  7
i 1  7  30 8.00 8.00 0
i 2  7  30 7.03 7.04 90
i 3  7  30 7.07 7.07 180
i 4  7  30 7.00 7.00 270
i 10 30 12
i 5  34 20 6    7
i 6  44 22 8.07 8.07 0   1   0.005
i 6  44 22 8.02 8.02 90  1   0.005
i 6  44 22 7.10 7.11 180 1   0.005
i 6  44 22 7.07 7.00 270 1   0.005
i 8  62 8  8.07 8.07 0   1.0 0.1
i 8  65 8  8.02 8.02 120 1.0 0.1
i 8  67 8  7.10 7.11 230 1.0 0.1
i 8  69 9  7.07 7.00 348 1.0 0.1
i 6  74 16 8.07 8.07 0   0.3 0.1
i 6  75 15 8.02 8.02 0   0.3 0.1
i 6  76 14 7.10 7.11 0   0.3 0.1
i 6  77 13 7.07 7.00 0   0.3 0.1
</CsScore>
</CsoundSynthesizer>
