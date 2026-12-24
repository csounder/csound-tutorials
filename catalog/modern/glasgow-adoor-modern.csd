<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-adoor-modern.csd: A Door
// Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, 0.5, 0.5, 270, 0.5)
Tab3@global:i = ftgen(3, 0, 8192, 9, 1, 1, 90)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: susanne hein
// instrument: adoor.orc
// human voice sound with gbuzzed pitch

grvbsig@global:a init 0

instr 1
  // jitter
  k1:k = linseg:k(0, p3 * 0.1, 0, p3 * 0.4, 0.4, p3 * 0.5, 0)
  a1:a = gbuzz(200, p4, 15, 1, k1, 3)
  rnd1:k = randi:k(0.02, 0.05)
  rnd2:k = randi:k(0.02, 0.111)
  rnd3:k = randi:k(0.02, 1.219)
  ksum:k = rnd1 + rnd2 + rnd3
  fnd:k = p4 * k1 + (p4 * ksum)
  // vibrato
  kaw:k = rand:k(0.03)
  awt:k = abs(kaw) + 0.03
  vib:k = oscil:k((fnd * awt), 5.2, 1)
  fund:k = vib + fnd
  // voicing source
  knh:k = int(11025 / p4)
  pulsev:a = buzz(ampdb(p7), fund, knh, 1)
  pulseqv:a = buzz(ampdb(p8), fund, knh, 1)
  lpfgv:a = reson(pulsev, 0, p5 * 1.414, 1)
  lpfgqv:a = reson(pulseqv, 0, p5 * 1.414, 1)
  lpfqs:a = reson(lpfgqv, 0, p6 * 1.414, 1)
  anv:a = balance(lpfgv, pulsev)
  qsv:a = balance(lpfqs, pulseqv)
  voicing:a = anv + qsv
  // noise source
  arnd:a = rand:a(1)
  modf:a = oscil:a(0.5, fund, 2)
  fric:a = (0.5 * arnd) + modf
  kah:k = ampdb(40) / 2
  modh:a = oscil:a(kah, fund, 2)
  spir:a = (kah * arnd) + modh
  // serial filters
  brfzc:a = voicing + spir
  bpf1c:a = reson(brfzc, 622.5, 80, 1)
  bpf2c:a = reson(bpf1c, 1028, 90, 1)
  bpf3c:a = reson(bpf2c, 2900, 120, 1)
  bpf4c:a = reson(bpf3c, 3900, 130, 1)
  bpf5c:a = bpf4c

  cascout:a = balance(bpf5c, voicing + spir)
  // parallel filters
  bpf2p:a = reson(fric * ampdb(-6), 1028, 90, 1)
  bpf3p:a = reson(fric * ampdb(-32), 2900, 120, 1)
  bpf4p:a = reson(fric * ampdb(-20), 3900, 130, 1)
  bpf5p:a = reson(fric * ampdb(-50), 4950, 140, 1)
  bypass:a = fric * ampdb(0)
  parout:a = bpf2p + bpf3p + bpf4p + bpf5p + bypass

  // envelope

  env:k = linseg:k(0, 0.05 * p3, 1, 0.01 * p3, 0.9, 0.79 * p3, 0.85, 0.15 * p3, 0)
  tot:a = (cascout + parout) * env
  aout:a = (tot * a1) / 200
  outall aout / 32768
  grvbsig = grvbsig + aout * p9
endin

instr 2
  sig:a = reverb(grvbsig, 5)
  outall sig / 32768
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: SUSANNE HEIN
// SCORE FOR: ADOOR.ORC

t 0 90

// p2 = Start time of the sound event in seconds
// p3 = Duration of the sound event in seconds
// p4 = Fundamental pitch of the sound
// p5 = LPF's cutoff frequency in Hz
// p6 = LPF's cutoff frequency in Hz
// p7 = Amplitude of normal voicing in dB
// p8 = Amplitude of quasi-sinusoidal voicing in dB

i 1 0 3  1311.12 1300 2093 86 80 0.03
i 2 0 10
e
</CsScore>
</CsoundSynthesizer>
