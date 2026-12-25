<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-yi-reverse-delay-modern.csd: Reverse Delay
// Steven Yi. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
instr 1999  // the end
  event_i "e", 0, 180
endin

instr 1

  amp:i = ampdbfs(p5)
  pch:i = p4
  ipan:i = 0.5

  sig:a = vco2(1, pch)
  sig += vco2(0.5, pch * semitone(random:i(-0.05, 0.05)), 12)
  sig += vco2(0.25, pch * 2, 10)

  sig *= amp * 0.75

  sig = zdf_ladder(sig, cpsmidinn(88), 0.5)
  sig *= transegr:a(0, 0.008, 0, 1, 1, -4.2, 0)

  ga1 += sig

endin

// FIXME: clicks
// delay time in seconds
opcode reverse_delay(sig:a, delay_time:i):a

  del_samps:i = ceil(delay_time * sr * 2)
  del_samps = del_samps % 2 == 1 ? del_samps + 1 : del_samps

  tab1:i = ftgen(0, 0, -del_samps, -10, 0)
  iwindow:i = ftgentmp(0, 0, del_samps, 16, 0, del_samps / 2, -10, 1, del_samps / 2, 10, 0)

  kphs:k init 0
  aphs:a init 0
  ndx:k = 0
  while (ndx < ksmps) do
  aphs[ndx] = kphs
  kphs = (kphs + 1) % del_samps
  ndx += 1
  od

  awindow:a = tablei:a(aphs * 2, iwindow, 0, 0, 1)
  read:a = tablei:a(del_samps - aphs - 1, tab1) * awindow
  tabw(sig, aphs, tab1)

  xout read

endop

instr Mixer
  a2:a = reverse_delay(ga1, 2)

  ar1:a, ar2:a reverbsc ga1, a2, 0.95, 12000

  outs ga1 + ar1 * 0.25, a2 + ar2 * 0.25

  ga1 = 0
endin

schedule("Mixer", 0, -1)

instr Main

  inotes:i[] = fillarray:i(60, 67, 64, 65, 62)

  if (random:i(0, 1) < 0.2) then
  note:i = inotes[p4 % lenarray(inotes)]

  schedule(1, 0, 0.25, cpsmidinn(note), -12)

  if (random:i(0, 1) < 0.1) then
  schedule(1, 0, 0.25, cpsmidinn(note) * 2, -12)
  endif
  endif
  schedule(p1, 0.25, 0, p4 + 1)
endin

schedule("Main", 0, 0, 0)
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
