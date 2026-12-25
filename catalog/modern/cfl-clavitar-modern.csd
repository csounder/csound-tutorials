<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-clavitar-modern.csd: Clavitar
// Hans Mikelson, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 11, 20)

// ;  Clavitar
// ; by Hans Mikelson
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gcenttmp@global:k init 0    // Cents, -100 to 100
gsemi@global:k init 0       // Semitones, -12 to 12
gpregn@global:k init 9.451  // Pregain, 0.001 to 100.001
grate@global:k init 1.251   // Wah Rate, 0.001 to 10.001

turnon 22

zakinit 50, 50
turnon 10
turnon 16
turnon 99

// ;Plucked Instrument
instr 1999                  // the end
  event_i "e", 0, 8
endin

instr 1
  amp:k = 1
  gamp@global:i = 1 * p5 / 127 // velocity
  // Tuning Block:
  gbend@global:k init 0     // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  tab1:i = 0
  ioutch:i = 1

  sig:a = pluck(amp, frq, cpsmidinn(midinn + i(gsemi) + 0.01 * i(gcenttmp)), tab1, 1)
  zawm sig, ioutch

endin

// ;Distortion:
instr 10

  dur:i = 0.4

  pregn:k = tonek((gpregn / 1000), 10)

  postg:k = 0.5 * 20000
  ka1:k = (0.01 - 0.5) / 8000
  ka2:k = (0 - 0.5) / 8000
  iinch:i = 1
  ioutch:i = 2
  outlvl:i = 0.05

  dclick:k = madsr:k(0.1, 0, 1, 0.5)

  sig:a = zar(iinch)

  ax1:a = sig * (pregn + ka1)
  ax2:a = -sig * (pregn + ka2)
  ax3:a = sig * pregn

  aout:a = (exp(ax1) - exp(ax2)) / (exp(ax3) + exp(-ax3)) * postg

  zaw aout * dclick, ioutch

  outL:a = clip(aout * dclick * outlvl * gamp, 0, 0.75)
  outR:a = clip(aout * dclick * outlvl * gamp, 0, 0.75)

  outL = dcblock2(outL)
  outR = dcblock2(outR)
  outs outL * 0.1, outR * 0.1

endin

// ;WahWah:
instr 16

  rate:k = tonek(grate, 10)
  depth:i = 4000
  low:i = 200
  fmix:i = 0.5 / 1000
  tab1:i = 1
  zin:i = 2

  osc1:k = oscil:k(0.5, rate, tab1, 0.25)
  osc2:k = osc1 + 0.5
  osc3:k = osc2

  lopass:k = depth * osc2 + low
  form1:k = 430 * osc2 + 300
  amp1:k = ampdb(-2 * osc3 + 59) * fmix
  form2:k = 220 * osc2 + 870
  amp2:k = ampdb(-14 * osc3 + 55) * fmix
  form3:k = 200 * osc2 + 2240
  amp3:k = ampdb(-15 * osc3 + 32) * fmix

  sig:a = zar(zin)

  filt:a = butterlp(sig, lopass)

  res1:a = reson(filt, form1, form1 / 8)
  res2:a = reson(filt, form2, form1 / 8)
  res3:a = reson(filt, form3, form1 / 8)

  resbal1:a = balance(res1, filt)
  resbal2:a = balance(res2, filt)
  resbal3:a = balance(res3, filt)

  aout:a = filt + amp1 * resbal1 + amp2 * resbal2 + amp3 * resbal3

  outL:a = clip(aout * 0.02, 0, 0.75)
  outR:a = clip(aout * 0.02, 0, 0.75)

  outL = dcblock2(outL)
  outR = dcblock2(outR)
  outs outL * gamp, outR * gamp

endin

instr 99
  zacl 0, 50
  zkcl 0, 50
endin

// ; Voice "Stealing" Instrument
instr 22
  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > 24 then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
