<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-knight-crackle-modern.csd: Crackle
// Richard Knight. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// globals
seed 0
zakinit 2, 2

// clicks
instr 1
  kb1:k = line:k(0.999, p3, -0.999)
  kb2:k = line:k(-0.999, p3, 0.999)
  a1:a = noise(5000, kb1)
  a2:a = noise(5000, kb2)
  a3:a = clip(a1, 0, 1)
  a4:a = clip(a2, 0, 1)
  a5:a = butterhp(a3, p5)
  a6:a = butterhp(a3, p5)
  amp:k = linseg:k(1, p3 * 0.1, 0.1, p3 * 0.9, 0)
  ipan:i = random:i(0, 1000)
  zawm a5 * amp * p4 * (ipan * 0.001), 1
  zawm a6 * amp * p4 * (1 - (ipan * 0.001)), 2
endin

// blip
instr 2
  randL:i = random:i(0, 1000)
  randR:i = random:i(0, 1000)
  randA:i = random:i(10, 200)
  a1:a = oscili:a(randA * 0.001, p4, 1)
  zawm a1 * (randL * 0.001), 1
  zawm a1 * (randR * 0.001), 2
endin

// master out
instr 9000
  aL:a = zar(1)
  aR:a = zar(2)
  outs ((aL * 0.9) * 0.74)*0.851, ((aR * 0.9) * 0.74)*0.851
  zacl 1, 2
endin

// stochastic subsequencer
instr 901
  rnd1:i = random:i(10, 1000)
  dur:i = rnd1 * 0.0001
  pos:i = 0
  hpf:i = random:i(500, 16000)
  while (pos <= p3) do
  rnd2:i = random:i(0, 100)
  amp:i = random:i(100, 1000)
  if (rnd2 > 70) then
  event_i "i", 1, pos, dur * 0.1, amp * 0.001, hpf
  endif

  rnd2 = random:i(0, 100)
  if (rnd2 > 99) then
  freq:i = random:i(4000, 17000)
  event_i "i", 2, pos, dur * 3, freq
  endif

  pos += dur

  od

  event_i "i", 9000, 0, p3
endin

// main stochastic sequencer
instr 999
  pos:i = 0
  while (pos <= p3) do
  dur:i = random:i(1, 5)
  event_i "i", 901, pos, dur
  pos += dur * 0.5
  od

endin
</CsInstruments>
<CsScore>
i 999 0 200
</CsScore>
</CsoundSynthesizer>
