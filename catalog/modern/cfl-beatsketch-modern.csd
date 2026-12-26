<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-beatsketch-modern.csd: Beat Sketch
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gkpan@global:k init 0       // Kick: Pan, -1 to 1
gspan@global:k init 0       // Snare: Pan, -1 to 1
ghpan@global:k init 0       // Hat: Pan, -1 to 1
gtpan@global:k init 0       // Tone: Pan, -1 to 1
gkpitch_@global:k init 1    // Kick: Pitch, 0.1 to 3
gkpitch@global:k init 1
gkattack_@global:k init 1   // Kick: Attack, 0.1 to 5
gkattack@global:k init 1
gklength_@global:k init 1   // Kick: Length, 0.5 to 3
gklength@global:k init 1
gspitch_@global:k init 1    // Snare: Pitch, 0.1 to 15
gspitch@global:k init 1
gslength_@global:k init 1   // Snare: Length, 0.1 to 3
gslength@global:k init 1
gsfilter_@global:k init 1   // Snare: Filter, 0.25 to 4
gsfilter@global:k init 1
ghpitch_@global:k init 1    // Hat: Pitch, 0.1 to 5
ghpitch@global:k init 1
ghattack_@global:k init 1   // Hat: Attack, 0.5 to 5
ghattack@global:k init 1
ghlength@global:k init 1    // Hat: Length, 0.1 to 25
gtpitch_@global:k init 1    // Tone: Pitch, 0.1 to 5
gtpitch@global:k init 1
gtattack_@global:k init 1   // Tone: Attack, 0.5 to 5
gtattack@global:k init 1
gtlength_@global:k init 1   // Tone: Length, 0.1 to 5
gtlength@global:k init 1
gkdist@global:k init 0      // Kick: Distortion
gsdist@global:k init 0      // Snare: Distortion
ghdist@global:k init 0      // Hat: Distortion
gtdist@global:k init 0      // Tone: Distortion
gklevel@global:k init 0.75  // Kick: Level, 0.001 to 1
gslevel@global:k init 0.75  // Snare: Level, 0 to 1
ghlevel@global:k init 0.75  // Hat: Level, 0 to 1
gtlevel@global:k init 0.75  // Tone: Level, 0 to 1

seed 0

turnon 10

gften@global:i = ftgen(1, 0, 4096, 10, 1)
instr 1999                  // the end
  event_i "e", 0, 11
endin

instr 10

  r1amount:k init 0         // Kick: Random attenuation, 0 to 1
  r2amount:k init 0         // Snare: Random attenuation, 0 to 1
  r3amount:k init 0         // Hat: Random attenuation, 0 to 1
  r4amount:k init 0         // Tone: Random attenuation, 0 to 1

  freq:k init 0             // Random frequency, 0 to 400

  rand1:k = gaussi:k(10, 1, freq)
  rand2:k = gaussi:k(100, 0.5, freq)
  rand3:k = gaussi:k(500, 0.11, freq)

  gkpitch = gkpitch_ * (1 + (rand1 * r1amount))
  gkattack = gkattack_ * (1 + (rand2 * r1amount))
  gklength = gklength_ * (1 + (rand3 * r1amount))

  gspitch = gspitch_ * (1 + (rand1 * r2amount))
  gslength = gslength_ * (1 + (rand2 * r2amount))
  gsfilter = gsfilter_ * (1 + (rand3 * r2amount))

  ghpitch = ghpitch_ * (1 + (rand1 * r3amount))
  ghattack = ghattack_ * (1 + (rand2 * r3amount))
  ghattack = ghattack * (1 + (rand3 * r3amount))

  gtpitch = gtpitch_ * (1 + (rand1 * r4amount))
  gtattack = gtattack_ * (1 + (rand2 * r4amount))
  gtlength = gtlength_ * (1 + (rand3 * r4amount))

endin

instr 1

  // Beat Sketch

  midinn:i = p4
  amp:i = 1 * p5 / 127

  kplay:k = amp
  splay:k = amp
  hplay:k = amp
  tplay:k = amp

  if (midinn != 60) then
  kplay = 0
  endif
  if (midinn != 62) then
  splay = 0
  endif
  if (midinn != 64) then
  hplay = 0
  endif
  if (midinn != 65) then
  tplay = 0
  endif

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; kick

  kenv:k = madsr:k(0.02 * max:i(i(gkattack), 0.0001), 0.2 * max:i(i(gklength), 0.0001), 0.001, 0.1)
  kamp:k = 12000 * kenv * kplay
  sub:a = oscili:a(kamp, 50 * gkpitch, 1)

  kenv2:k = madsr:k(0.001 * max:i(i(gkattack), 0.0001), 0.015 * max:i(i(gklength), 0.0001), 0.01, 0.001)
  kamp2:k = 7000 * kenv * kplay
  kcps:k = 208 * kenv2 * gkpitch
  kmode:i = 12
  kpw:k = 0.5
  kphs:k = 0
  knyx:i = 0.32
  toned:a = vco2(kamp2, kcps, kmode, kpw, kphs, knyx)

  kenv3:k = madsr:k(0.1 * max:i(i(gkattack), 0.0001), 0.2 * max:i(i(gklength), 0.0001), 0.001, 0.1)
  kamp3:k = 200 * kenv3 * kplay
  kfmod:k = oscil:k(1, 82, 1)
  kcps2:k = kfmod * 200 * (1 + (kfmod * kenv3)) * gkpitch
  resonate:a = oscili:a(kamp3, kcps2, 1)

  kenv4:k = madsr:k(0.0001 * max:i(i(gkattack), 0.0001), 0.01 * max:i(i(gklength), 0.0001), 0.001, 0.001)
  krange:k = 5000 * kenv4
  kampgaus:k = 1 * kenv4 * kplay
  kcpsgaus:k = 5000 * kenv4
  attack:a = gaussi:a(krange, kampgaus, kcpsgaus)

  kmix_:a = (sub + toned + attack + resonate)

  kmix:a = kmix_ * gklevel

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; snare

  senv:k = madsr:k(0.00001, 0.15 * max:i(i(gslength), 0.0001), 0, 0.1 * max:i(i(gslength), 0.0001))
  samp:k = 5000 * senv * splay
  fract:a = fractalnoise(samp, 0)
  sampw:k = 9000 * senv * splay
  white:a = noise(sampw, 0.012 * gspitch)
  anoise:a = fract + white

  senv2:k = madsr:k(0.0001, 0.02 * max:i(i(gslength), 0.0001), 0, 0.1 * max:i(i(gslength), 0.0001))
  sfmod:k = oscil:k(0.5, 309, 1)
  samp2:k = 3000 * senv2 * splay
  scps:k = 700 * (0.1 * sfmod) * gspitch
  toned = oscili:a(samp2, scps, 1)

  senv3:k = madsr:k(0.0001, 0.05 * max:i(i(gslength), 0.0001), 0, 0.02 * max:i(i(gslength), 0.0001))
  sfmod2:k = oscil:k(1, 510, 1)
  samp3:k = 10000 * senv3 * splay
  scps2:k = 1200 * (0.1 * sfmod2) * gspitch
  toned2:a = oscili:a(samp3, scps2, 1)

  smix_:a = (anoise + toned + toned2) * 3

  sfilt:a = butterbp(smix_, 1500 * gsfilter, 1000)

  smix:a = sfilt * gslevel

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; hats

  ihamp:i = 6000 * i(hplay)
  hdamp:i = 0.4             // damp for accents / open
  acrunch:a = crunch((ihamp / 32768), 0.001, 20, hdamp, 0.000001)

  acrunch = acrunch * 32768

  henv:k = madsr:k(0.01 * max:i(i(ghattack), 0.0001), 0.01 * max:i(i(ghlength), 0.0001), 0, 0.001) // sustain for openness / attack
  khamp:k = 8000 * henv * hplay
  hnoise:a = noise(khamp, 0.001 * ghpitch)

  hmix_:a = acrunch + hnoise

  hmenv:k = madsr:k(0.01 * max:i(i(ghattack), 0.0001), 1 * max:i(i(ghlength), 0.0001), 0, 0.1)

  hfilt:a = butterbp(hmix_ * hmenv, 6000 * ghpitch, 1000)

  hmix:a = hfilt * ghlevel

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; tones

  tenv:k = madsr:k(0.001 * max:i(i(gtattack), 0.0001), 0.2 * max:i(i(gtlength), 0.0001), 0, 0.2 * max:i(i(gtlength), 0.0001))
  tenv2:k = madsr:k(0.01 * max:i(i(gtattack), 0.0001), 0.8 * max:i(i(gtlength), 0.0001), 0, 0.5 * max:i(i(gtlength), 0.0001))

  tamp:k = 8000 * tenv * tplay
  tcps:k = 200 * tenv2 * gtpitch
  atosc:a = oscili:a(tamp, tcps, 1)

  ktosc:k = downsamp(atosc)

  tamp2:k = 6000 * tenv * tplay
  tcps2:k = tcps * (1 + (ktosc * 0.0001))
  tmode:i = 12
  tpw:k = 0.5
  tphs:k = 0
  tnyx:i = 0.35
  tvco:a = vco2(tamp2, tcps2, tmode, tpw, tphs, tnyx)

  tdam:a = dam(atosc, 0.3, 0.3, 0.3, 0.1, 0.001)
  tdam2:a = dam(tvco, 0.3, 0.3, 0.3, 0.1, 0.001)

  tout:a = ((tdam + tdam2) / 2)

  tmix:a = tout * gtlevel

  // atleft =  atdam+(atdam2*.2)
  // atleft =  atleft*gktlevel
  // atright =  atdam2+(atdam*.2)
  // atright =  atright*gktlevel

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; mixer

  mixerL:a = ((kmix / (1.001 + gkpan)) + (smix / (1.001 + gspan)) + (hmix / (1.001 + ghpan)) + (tmix / (1.001 + gtpan))) * 2
  mixerR:a = ((kmix * (1.001 + gkpan)) + (smix * (1.001 + gspan)) + (hmix * (1.001 + ghpan)) + (tmix * (1.001 + gtpan))) * 2

  mixerL = clip(mixerL, 2, 30000)
  mixerR = clip(mixerR, 2, 30000)
  outs mixerL / 32768, mixerR / 32768

endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
