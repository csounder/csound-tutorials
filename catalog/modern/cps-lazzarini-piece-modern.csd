<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-lazzarini-piece-modern.csd: Piece
// Victor Lazzarini. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999  // the end
  event_i "e", 0, 180
endin

instr 1
  amp:i = p4
  att:i = p5
  dec:i = p6
  fr1:i = p7
  fr2:i = p8
  bw1:i = p9
  bw2:i = p10
  ipan:i = p11
  sus:i = p3 - (att + dec)
  anoise:a = randi:a(amp, expon(bw1, p3, bw2))
  sine:a = oscili:a(anoise, expon(fr1, p3, fr2))
  env:a = expseg:a(0.001, att, 1, sus, 1, dec, 0.001)
  left:a, right:a pan2 sine * env, ipan
  outs left, right
  ga1 += left * 0.2
  ga2 += right * 0.2
endin

instr 100
  a1:a, a2:a reverbsc ga1, ga2, 0.7, 5000
  outs a1, a2
  ga1@global:a = a(0)
  ga2@global:a = a(0)
endin

schedule(100, 0, 190)

instr 2
  ik:i = 0
  ncr:i = p5
  istart:i = p6
  end:i = p7
  while ik < p4 do
  dur:i = p4 * 3 - ik / 2
  schedule 1, ik, dur, 0.05, 0.1 * dur, 0.5 * dur, 0.01 + abs(istart + ik * 100), 0.01 + abs(end - ik * 50), abs(30 * ik + 1), 500, 1 - ik / 10
  ik += ncr
  od
endin

schedule(2, 1, 0, 30, 1, 1000, 750)
schedule(2, 10, 0, 10, 0.2, 10000, 500)
schedule(2, 20, 0, 20, 0.5, 300, 8000)

instr 3
  ik:i = 0
  inc:i = 0
  step:i = p4
  sinc:i = p5
  amp:i = p7
  dur:i = p3
  ifr:i = p8
  ibw:i = p9
  while ik < p6 do
  schedule 1, inc, dur, amp, 0.005, 0.09, ibw, ibw, ifr, ifr, 0.5
  ik += 1
  inc += step
  step += sinc
  od
  turnoff
endin

schedule(3, 30, 0.15, 0.1, 0.01, 150, 0.75, 80, 50)
schedule(3, 45, 0.09, 0.1, 0.005, 130, 0.9, 95, 80)
schedule(3, 60, 0.21, 0.1, 0.001, 180, 0.5, 40, 35)

instr 4
  ik:i = 0
  inc:i = 0
  step:i = p4
  sincr:i = p5
  fr1:i = p7
  fr2:i = p8
  dir:i = p9
  dur:i = p3
  amp:i = p10
  while ik < p6 do
  schedule 1, inc, dur, amp, 0.005, 1.9 - 0.01 * ik, 4000, 3000, 3000, 2500, (dir == 1 ? 1 - ik / 55 : ik / 550)
  ik += 1
  inc += step
  step += sincr
  od
  turnoff
endin

schedule(4, 80, 2, 0.5, -0.01, 70, 4000, 3000, 0, 0.05)
schedule(4, 80, 1.5, 0.9, -0.001, 80, 2000, 8000, 1, 0.05)
schedule(4, 70, 4, 0.2, 0.01, 75, 700, 10000, 1, 0.06)
schedule(4, 70, 3, 0.7, -0.001, 60, 5000, 1000, 0, 0.04)

instr 5
  ic:i = 0
  while ic < p4 do
  ik:i = 0
  offt:i = ic * 5
  while ik < p5 do
  schedule 1, ik + offt, 20 - ik / 2, 0.02 + 0.01 * ic, 0.1 - 0.011 * ic, 1.2, 50 + ik * 10 + ic * 100, 750 + ik * 100 + ic * 400, 30 * ik + 1, 1500 + 200 * ic, 1 - ik / 10
  ik += 1
  od
  ic += 1
  od
endin

schedule(5, 90, 0, 10, 10)

instr 6
  amp:i = p4
  ik:i = 0
  ncr:i = p6
  istart:i = p7
  end:i = p8
  nter:i = p9
  ist:i = 0
  dur:i = p3
  while ik < p5 do
  schedule 1, ist, dur, amp, 0.1, 0.5, istart * (ik + 1) * nter, istart * (ik + 1) * nter, 0.1, 10, 1 - ik / 10
  ik += 1
  ist += ncr
  od
  turnoff
endin

schedule(6, 0, 35, 0.01, 60, 0.1, 100, 150, 1.25)
schedule(6, 3, 28, 0.02, 30, 0.15, 300, 450, 1.2)
schedule(6, 6, 23, 0.05, 20, 0.23, 1050, 810, 1.15)

schedule(6, 135, 40, 0.01, 60, 0.1, 10000, 15000, 1 / 2.3)
schedule(6, 138, 37, 0.02, 30, 0.15, 3000, 4500, 1 / 1.9)
schedule(6, 147, 27, 0.05, 20, 0.23, 1050, 810, 1 / 1.55)

event_i "e", 0, 190
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
