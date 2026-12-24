<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-moro-accelerate-modern.csd: Sleigh Bells That Speed Up
// Nicola Moro. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 7, 0.00078125, 1024, 0.015625, 1024, 0.03125, 1024, 0.0625, 1024, 0.125, 1024, 0.25, 1024, 0.5, 1024, 1., 1024, 2.)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 2049, 1, "bellfunc.aif", 0, 0, 0)
Tab4@global:i = ftgen(4, 0, 4096, 5, 0.0001, 1024, 1, 2048, 1, 1024, 0.0001)

// /
// Nicola Moro             /
// NYU spring 2005              /
// /

maxalloc 1, 4

instr 1
  fire:k init 1
  drip:k init 1
  env:k init 0
  read:k = linseg:k(0, p3, 1)
  menv:k = table:k(read, 3, 1, 0)
  menv = menv * menv
  ktempo:k = table:k(read, 1, 1, 0)
  // ktempo pow 2,(kread*8)
  speed:k = 240 * ktempo * 4 / 60
  kphasor:k = phasor:k(speed, 0)

  if (kphasor > 0.9 && drip == 1) then
  event "i", 3, 0, 1, 200
  drip = 0
  elseif (kphasor <= 0.9) then
  drip = 1
  endif
  kpan:k = randi:k(0.5, speed * 2, 0, 0.5)
  anoise:a = noise(32767, 1)
  if (read >= 0.125 && fire == 1) then
  fire = 0
  event "i", 1, 0, 20, kpan
  endif
  anoise = butterbp(anoise, 400, 10)
  anoise = butterbp(anoise, 400, 10)
  anoise = anoise * 10
  outs (anoise * env * menv) * 0.046, (anoise * env * menv) * 0.046
endin

instr 2
  a1:a = a(0)
  outs a1 * 0.046, a1 * 0.046
endin

instr 3
  a3:a = sleighbells(20000, 0.01)
  outs (a3 * p4 * 0.005) * 0.046, ((1 - p4) * a3 * 0.005) * 0.046
endin
</CsInstruments>
<CsScore>
// F1 0 4096 7  0.0625 1024 0.125 1024 0.25 1024 0.5 1024 1. 1024

// i0 0 600
i 1 0 20
i 2 0 60
</CsScore>
</CsoundSynthesizer>
