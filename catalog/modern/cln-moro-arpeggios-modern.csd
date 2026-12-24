<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-moro-arpeggios-modern.csd: Arpeggios at Will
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
Tab5@global:i = ftgen(5, 0, 16, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16)

// /
// Nicola Moro             /
// NYU spring 2005              /
// /
// generates instant and random "ambient" sounds

maxalloc 1, 8
maxalloc 3, 16
instr 1999  // the end
  event_i "e", 0, 40
endin

instr 1
  fire:k init 1
  drip:k init 1
  gtime@global:k init 0
  env:k init 0
  fund:i = 159
  read:k = linseg:k(0, p3, 1)
  menv:k = table:k(read, 3, 1, 0)
  menv = menv * menv
  ktempo:k = table:k(read, 1, 1, 0)
  // ktempo pow 2,(kread*8)
  speed:k = 240 * ktempo * 4 / 60
  kphasor:k = phasor:k(speed, 0)

  freqread:k = randi:k(0.5, speed, 0, 0, 0.5)
  freqread = freqread * freqread
  freq:k = table:k(freqread, 5, 1, 0, 1)
  panspeed:k = jitter(3, 0.4, 2)
  // ktime line 0,p3,p3

  if (kphasor > 0.9 && drip == 1) then
  event "i", 3, 0, 7, 1., freq * fund, panspeed
  drip = 0
  elseif (kphasor <= 0.9) then
  drip = 1
  endif
  kpan:k = randi:k(0.5, speed * 2, 0, 0.5)
  anoise:a = noise(1, 1)
  if (read >= 0.125 && fire == 1) then
  fire = 0
  event "i", 1, 0, 20
  endif
  anoise = butterbp(anoise, 400, 10)
  anoise = butterbp(anoise, 400, 10)
  anoise = anoise * 10
  outs anoise * env * menv, anoise * env * menv
endin

instr 2
  a1:a = a(0)
  gtime = line:k(0, p3, p3)
  outs a1, a1
endin

instr 3
  env:k = linseg:k(0, p3 * 0.3, 1, p3 * 0.1, 0.2, p3 * 0.6, 0)
  kpan:k = randi:k(0.5, p6, 0, 0.1, 0.5)
  freq:k = jitter(0.008 * p5, 0.3, 4)
  freq2:k = jitter(freq, 0.3, 7)
  a1:a = oscil:a(p4, p5 + freq, 2)
  a2:a = oscil:a(p4, p5 + freq2, 2)
  a1 = (a1 + a2) * 0.11 * env
  outs a1 * kpan, a1 * (1 - kpan)
endin
</CsInstruments>
<CsScore>
i 1999 0 40  // stops after 40 seconds
// F1 0 4096 7  0.0625 1024 0.125 1024 0.25 1024 0.5 1024 1. 1024
// i0 0 600

i 2 0 12
i 1 0 10
</CsScore>
</CsoundSynthesizer>
