<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// subtractive-9-modern.csd: Stereo, drive and space
// Step 9 of 9: Build a subtractive synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "wave"
chnset 21, "cc_wave"
chnset 1, "pw"
chnset 22, "cc_pw"
chnset 0, "wave2"
chnset 23, "cc_wave2"
chnset 0.25, "oct2"
chnset 24, "cc_oct2"
chnset 0.57, "det"
chnset 25, "cc_det"
chnset 0.7, "mix1"
chnset 26, "cc_mix1"
chnset 0.6, "mix2"
chnset 27, "cc_mix2"
chnset 0.3, "sub"
chnset 28, "cc_sub"
chnset 0, "noi"
chnset 14, "cc_noi"
chnset 0.5, "color"
chnset 15, "cc_color"
chnset 0, "ftype"
chnset 16, "cc_ftype"
chnset 0.52, "cut"
chnset 17, "cc_cut"
chnset 0.35, "res"
chnset 18, "cc_res"
chnset 0.4, "track"
chnset 19, "cc_track"
chnset 0.8, "famt"
chnset 70, "cc_famt"
chnset 0.125, "fa"
chnset 71, "cc_fa"
chnset 0.583, "fd"
chnset 72, "cc_fd"
chnset 0.2, "fs"
chnset 73, "cc_fs"
chnset 0.543, "fr"
chnset 74, "cc_fr"
chnset 0.125, "aa"
chnset 75, "cc_aa"
chnset 0.543, "ad"
chnset 76, "cc_ad"
chnset 0.75, "as"
chnset 77, "cc_as"
chnset 0.518, "ar"
chnset 78, "cc_ar"
chnset 0, "lwave"
chnset 79, "cc_lwave"
chnset 0.769, "lrate"
chnset 80, "cc_lrate"
chnset 0.04, "lpit"
chnset 81, "cc_lpit"
chnset 0, "lpw"
chnset 82, "cc_lpw"
chnset 0, "lcut"
chnset 83, "cc_lcut"
chnset 0.071, "drive"
chnset 84, "cc_drive"
chnset 0.3, "cho"
chnset 85, "cc_cho"
chnset 0.15, "del"
chnset 86, "cc_del"
chnset 0.368, "dtime"
chnset 87, "cc_dtime"
chnset 0.25, "rev"
chnset 88, "cc_rev"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
wave:i = chnget:i("wave")
gwave@global:k init int(wave * 3 + 0.5)
ipw:i = chnget:i("pw")
gkpw@global:k init 0.05 + ipw * 0.45
wave2:i = chnget:i("wave2")
gwave2@global:k init int(wave2 * 3 + 0.5)
oct2:i = chnget:i("oct2")
goct2@global:k init int(oct2 * 4 + 0.5)
det:i = chnget:i("det")
gdet@global:k init -50 + det * 100
mix1:i = chnget:i("mix1")
gmix1@global:k init mix1
mix2:i = chnget:i("mix2")
gmix2@global:k init mix2
sub:i = chnget:i("sub")
gsub@global:k init sub
noi:i = chnget:i("noi")
gnoi@global:k init noi
color:i = chnget:i("color")
gcolor@global:k init int(color * 2 + 0.5)
ftype:i = chnget:i("ftype")
gftype@global:k init int(ftype * 4 + 0.5)
cut:i = chnget:i("cut")
gcut@global:k init 40 * 400^cut
res:i = chnget:i("res")
gres@global:k init res
track:i = chnget:i("track")
gtrack@global:k init track
famt:i = chnget:i("famt")
gfamt@global:k init -5 + famt * 10
ifa:i = chnget:i("fa")
gkfa@global:k init 0.002 * 1500^ifa
ifd:i = chnget:i("fd")
gkfd@global:k init 0.02 * 250^ifd
ifs:i = chnget:i("fs")
gkfs@global:k init ifs
ifr:i = chnget:i("fr")
gkfr@global:k init 0.02 * 250^ifr
iaa:i = chnget:i("aa")
gkaa@global:k init 0.002 * 1500^iaa
iad:i = chnget:i("ad")
gkad@global:k init 0.02 * 250^iad
ias:i = chnget:i("as")
gkas@global:k init ias
iar:i = chnget:i("ar")
gkar@global:k init 0.02 * 250^iar
lwave:i = chnget:i("lwave")
glwave@global:k init int(lwave * 4 + 0.5)
lrate:i = chnget:i("lrate")
glrate@global:k init 0.05 * 400^lrate
lpit:i = chnget:i("lpit")
glpit@global:k init lpit * 2
lpw:i = chnget:i("lpw")
glpw@global:k init lpw
lcut:i = chnget:i("lcut")
glcut@global:k init lcut * 3
drive:i = chnget:i("drive")
gdrive@global:k init 1 + drive * 7
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

// one controller: a knob on the screen and a midi cc share one channel
opcode Control(Sname:S, inum:i):k
  Scc:S = sprintf("cc_%s", Sname)
  kcc:k = chnget:k(Scc)        // the cc number of this control
  learn:k = chnget:k("learn")
  if gnewcc == 1 then
  if learn == inum then        // MIDI learn: this control is waiting
  kcc = gkcc
  chnset kcc, Scc
  chnset k(1), "learn"
  endif
  if gkcc == kcc then
  chnset gccval / 127, Sname
  endif
  endif
  val:k = chnget:k(Sname)
  isv:i = chnget:i(Sname)
  val = portk(val, 0.03, isv)  // no steps when you turn it
  xout val
endop

// one oscillator with a choice of four waves
opcode Wave(kcps:k, kpw:k, iwave:i):a
  if iwave == 0 then
  aout:a = vco2(1, kcps)        // sawtooth: all harmonics
  elseif iwave == 1 then
  aout = vco2(1, kcps, 2, kpw)  // pulse: the width changes the harmonics
  elseif iwave == 2 then
  aout = vco2(1.6, kcps, 12)    // triangle: soft, odd harmonics only
  else
  aout = poscil:a(1.2, kcps)    // sine: no harmonics to filter
  endif
  xout aout
endop

// noise in three colors
opcode Noise(icolor:i):a
  white:a = rand:a(1, 2, 1)
  if icolor == 0 then
  aout:a = white
  elseif icolor == 1 then
  aout = pinker()         // 3 db softer with every octave
  else
  aout = tone(white, 60)  // 6 db softer with every octave
  aout = aout * 12
  endif
  xout aout
endop

// five filters
opcode Filter(ain:a, kcf:k, kres:k, itype:i):a
  if itype == 0 then
  aout:a = moogladder(ain, kcf, kres * 0.95)  // 24 db per octave, round
  aout = aout * (1 + kres * 1.5)              // the bass gets weak with resonance: give it back
  elseif itype == 1 then
  aout = diode_ladder(ain, kcf, kres * 15)    // the filter of the tb-303
  aout = aout * (1 + kres * 2)
  else
  kq:k = 0.6 + kres * 12
  ahp:a, alp:a, abp:a, abr:a statevar ain, kcf, kq
  aout = (itype == 2 ? alp : (itype == 3 ? abp : ahp))
  endif
  xout aout
endop

// one lfo with five shapes, from -1 to 1
opcode Lfo(krate:k, ishape:i):k
  kphs:k = phasor:k(krate)
  if ishape == 0 then
  kout:k = sin(kphs * 6.2832)
  elseif ishape == 1 then
  kout = 1 - 4 * abs(kphs - 0.5)
  elseif ishape == 2 then
  kout = (kphs < 0.5 ? 1 : -1)
  elseif ishape == 3 then
  kout = 1 - 2 * kphs
  else
  kout = randh:k(1, krate, 2)  // a new random value for each cycle
  endif
  xout kout
endop

// chorus, stereo delay and reverb for the whole instrument
opcode Space(aL:a, aR:a, kcho:k, kdel:k, kms:k, krev:k):(a,a)
  alfo:a = poscil:a(2.5, 0.4)
  lfo2:a = poscil:a(2.5, 0.53)
  ac1:a = vdelay3(aL, 14 + alfo, 50)
  ac2:a = vdelay3(aR, 17 + lfo2, 50)
  aL = aL + ac2 * kcho  // the chorus crosses the sides
  aR = aR + ac1 * kcho
  adL:a init 0
  adR:a init 0
  ams:a = interp(kms)
  abL:a delayr 1.1
  atL:a = deltap3(ams / 1000)
  delayw aL + adR * 0.45
  abR:a delayr 1.1
  atR:a = deltap3(ams / 1000)
  delayw aR + adL * 0.45
  adL = tone(atL, 4500)
  adR = tone(atR, 4500)
  aL = aL + adL * kdel
  aR = aR + adR * kdel
  arL:a, arR:a reverbsc aL, aR, 0.85, 8000
  aL = aL + arL * krev
  aR = aR + arR * krev
  xout aL, aR
endop

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  wave:i = i(gwave)
  wave2:i = i(gwave2)
  vel:i = amp / 0.3
  klfo:k = Lfo(glrate, i(glwave))
  pit:k = kcps * semitone(klfo * glpit)                   // LFO to pitch: vibrato
  kpw:k = limit:k(gkpw + klfo * glpw * 0.4, 0.04, 0.96)   // LFO to pulse width
  cps2:k = pit * powoftwo(goct2 - 2) * cent(gdet)
  osc1:a = Wave(pit, kpw, wave)
  osc2:a = Wave(cps2, kpw, wave2)
  sub:a = vco2(1, pit * 0.5, 10)
  anoise:a = Noise(i(gcolor))
  mid:a = sub * gsub + anoise * gnoi
  mixL:a = (osc1 * gmix1 + osc2 * gmix2 * 0.5 + mid) * 0.7 // more of oscillator 1
  mixR:a = (osc1 * gmix1 * 0.5 + osc2 * gmix2 + mid) * 0.7 // more of oscillator 2
  fenv:k = madsr:k(i(gkfa), i(gkfd), i(gkfs), i(gkfr))
  kcf:k = gcut * (icps / 261.6)^gtrack * powoftwo(fenv * gfamt * (0.4 + 0.6 * vel) + klfo * glcut) // LFO to cutoff
  kcf = limit:k(kcf, 20, 18000)
  filL:a = Filter(mixL, kcf, gres, i(gftype))
  filR:a = Filter(mixR, kcf * 1.02, gres, i(gftype))
  env:k = madsr:k(i(gkaa), i(gkad), i(gkas), i(gkar))
  gaL = gaL + filL * env * amp
  gaR = gaR + filR * env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  wave:k = Control("wave", 3)
  gwave = int(wave * 3 + 0.5)
  kpw:k = Control("pw", 4)
  gkpw = 0.05 + kpw * 0.45
  wave2:k = Control("wave2", 5)
  gwave2 = int(wave2 * 3 + 0.5)
  oct2:k = Control("oct2", 6)
  goct2 = int(oct2 * 4 + 0.5)
  det:k = Control("det", 7)
  gdet = -50 + det * 100
  mix1:k = Control("mix1", 8)
  gmix1 = mix1
  mix2:k = Control("mix2", 9)
  gmix2 = mix2
  sub:k = Control("sub", 10)
  gsub = sub
  noi:k = Control("noi", 11)
  gnoi = noi
  color:k = Control("color", 12)
  gcolor = int(color * 2 + 0.5)
  ftype:k = Control("ftype", 13)
  gftype = int(ftype * 4 + 0.5)
  cut:k = Control("cut", 14)
  gcut = 40 * 400^cut
  res:k = Control("res", 15)
  gres = res
  track:k = Control("track", 16)
  gtrack = track
  famt:k = Control("famt", 17)
  gfamt = -5 + famt * 10
  kfa:k = Control("fa", 18)
  gkfa = 0.002 * 1500^kfa
  kfd:k = Control("fd", 19)
  gkfd = 0.02 * 250^kfd
  kfs:k = Control("fs", 20)
  gkfs = kfs
  kfr:k = Control("fr", 21)
  gkfr = 0.02 * 250^kfr
  kaa:k = Control("aa", 22)
  gkaa = 0.002 * 1500^kaa
  kad:k = Control("ad", 23)
  gkad = 0.02 * 250^kad
  kas:k = Control("as", 24)
  gkas = kas
  kar:k = Control("ar", 25)
  gkar = 0.02 * 250^kar
  lwave:k = Control("lwave", 26)
  glwave = int(lwave * 4 + 0.5)
  lrate:k = Control("lrate", 27)
  glrate = 0.05 * 400^lrate
  lpit:k = Control("lpit", 28)
  glpit = lpit * 2
  lpw:k = Control("lpw", 29)
  glpw = lpw
  lcut:k = Control("lcut", 30)
  glcut = lcut * 3
  drive:k = Control("drive", 31)
  gdrive = 1 + drive * 7
  cho:k = Control("cho", 32)
  gcho = cho
  del:k = Control("del", 33)
  gdel = del
  dtime:k = Control("dtime", 34)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 35)
  grev = rev
endin

instr 95                                                  // the output for all notes together
  aL:a = tanh(gaL * gdrive) / sqrt(gdrive)                // saturation for all notes together
  aR:a = tanh(gaR * gdrive) / sqrt(gdrive)
  aL, aR Space aL * gvolume * gvolume * 2, aR * gvolume * gvolume * 2, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)
  gaL = 0
  gaR = 0
endin

</CsInstruments>
<CsScore>
// THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
