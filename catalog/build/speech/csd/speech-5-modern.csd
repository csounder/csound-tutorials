<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// speech-5-modern.csd: Melody and space
// Step 5 of 5: Build a speech synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "word"
chnset 21, "cc_word"
chnset 0.523, "speed"
chnset 22, "cc_speed"
chnset 0.645, "glide"
chnset 23, "cc_glide"
chnset 0.286, "size"
chnset 25, "cc_size"
chnset 1, "voice"
chnset 26, "cc_voice"
chnset 1, "hiss"
chnset 27, "cc_hiss"
chnset 0, "mono"
chnset 28, "cc_mono"
chnset 0.333, "fall"
chnset 14, "cc_fall"
chnset 0.438, "rel"
chnset 15, "cc_rel"
chnset 0, "cho"
chnset 16, "cc_cho"
chnset 0, "del"
chnset 17, "cc_del"
chnset 0.368, "dtime"
chnset 18, "cc_dtime"
chnset 0.1, "rev"
chnset 19, "cc_rev"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
word:i = chnget:i("word")
gword@global:k init int(word * 5 + 0.5)
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 10^speed
glide:i = chnget:i("glide")
gglide@global:k init 2 * 60^glide
size:i = chnget:i("size")
gsize@global:k init 0.8 + size * 0.7
ivoice:i = chnget:i("voice")
gvoice@global:k init ivoice
hiss:i = chnget:i("hiss")
ghiss@global:k init hiss
mono:i = chnget:i("mono")
gmono@global:k init mono
fall:i = chnget:i("fall")
gfall@global:k init fall * 12
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 100^rel
cho:i = chnget:i("cho")
gcho@global:k init cho
del:i = chnget:i("del")
gdel@global:k init del
dtime:i = chnget:i("dtime")
gdtime@global:k init 30 + dtime * 870
rev:i = chnget:i("rev")
grev@global:k init rev

// the function tables
gcos@global:i = ftgen(3, 0, 16384, 11, 1)                 // cosine
// one table for each thing the mouth does, with one number per phoneme
gif1@global:i = ftgen(10, 0, 32, -2, 500, 270, 390, 530, 660, 640, 730, 570, 440, 300, 490, 450, 360, 310, 290, 260, 250, 250, 500, 300, 300, 300, 300, 400, 300, 300, 300, 250, 300, 400) // formant 1
gif2@global:i = ftgen(11, 0, 32, -2, 1500, 2290, 1990, 1840, 1720, 1190, 1090, 840, 1020, 870, 1350, 880, 1000, 1060, 610, 2070, 1000, 1500, 1500, 1700, 1700, 1700, 1100, 1700, 1900, 900, 1700, 900, 1300, 1500) // formant 2
gif3@global:i = ftgen(12, 0, 32, -2, 2500, 3010, 2550, 2480, 2410, 2390, 2440, 2410, 2240, 2240, 1690, 2300, 2600, 1380, 2150, 3020, 2200, 2500, 2500, 2600, 2500, 2600, 2300, 2600, 2500, 2200, 2600, 2200, 2500, 2500) // formant 3
giav@global:i = ftgen(13, 0, 32, -2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0.7, 0.7, 0.7, 0.7, 0.35, 0.35, 0, 0, 0, 0.4, 0, 0, 0, 0, 0.3, 0.4, 0, 0) // voice
giah@global:i = ftgen(14, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.5, 0, 0, 0, 0, 0.1, 0.3, 0.4, 0, 0, 0, 0) // breath
giaf@global:i = ftgen(15, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.5, 0.5, 0.3, 0.15, 0.7, 0.5, 0.2, 0.4, 0.1, 0.15, 0) // hiss
giff@global:i = ftgen(16, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6500, 2900, 5500, 7500, 4200, 1900, 1000, 3600, 700, 6000, 0) // pitch of the hiss
gdur@global:i = ftgen(17, 0, 32, -2, 80, 150, 110, 130, 160, 110, 170, 170, 110, 150, 170, 150, 80, 80, 80, 70, 90, 80, 80, 130, 130, 100, 110, 45, 50, 45, 45, 45, 90, 55) // length in ms
// the words, as numbers of phonemes
gword1@global:i = ftgen(30, 0, 16, -2, 18, 3, 12, 11, 9, -1) // H EH L OW UW
gword2@global:i = ftgen(31, 0, 16, -2, 19, 1, 19, 6, 9, 17, 26, -1) // S IY S AA UW N D
gword3@global:i = ftgen(32, 0, 16, -2, 24, 5, 16, 29, 25, 15, 9, 29, 23, 10, -1) // k ah m gap p y uw gap t er
gword4@global:i = ftgen(33, 0, 16, -2, 16, 15, 9, 21, 2, 29, 24, -1) // m y uw z ih gap k
gword5@global:i = ftgen(34, 0, 16, -2, 26, 6, 29, 24, 29, 23, 10, 27, 1, -1) // d aa gap k gap t er b iy
gword6@global:i = ftgen(35, 0, 16, -2, 14, 5, 17, 29, 23, 9, 28, 13, 1, -1) // w ah n gap t uw th r iy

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

// a mouth with three formants
opcode Mouth3(ain:a, kf1:k, kf2:k, kf3:k):a
  a1:a = reson(ain, kf1 * gsize, 70, 1)
  a2:a = reson(ain, kf2 * gsize, 100, 1)
  a3:a = reson(ain, kf3 * gsize, 140, 1)
  aout:a = a1 + a2 * 0.6 + a3 * 0.35
  xout aout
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
  word:i = 30 + i(gword)                                  // the table of the word
  kn:k init 0
  kt:k init 0
  kph:k = table:k(kn, word)
  end:k = (kph < 0 ? 1 : 0)                               // -1 is the end of the word
  kph = (kph < 0 ? 0 : kph)
  dur:k = table:k(kph, 17)
  kt = kt + 1000 * ksmps / sr * gspeed
  if kt > dur && end == 0 then
  kt = 0
  kn = kn + 1                                             // the next phoneme
  endif
  kf1:k = table:k(kph, 10)
  kf2:k = table:k(kph, 11)
  kf3:k = table:k(kph, 12)
  kav:k = table:k(kph, 13)
  kah:k = table:k(kph, 14)
  kaf:k = table:k(kph, 15)
  kff:k = table:k(kph, 16)
  kgl:k = gglide / 1000
  kf1 = portk(kf1, kgl, 500)                              // the tongue needs time to move
  kf2 = portk(kf2, kgl, 1500)
  kf3 = portk(kf3, kgl, 2500)
  kav = portk(kav, 0.008)
  kah = portk(kah, 0.006)
  kaf = portk(kaf, 0.006)
  kline:k = line:k(0, 1, -1)                              // the pitch falls during the word
  kline = limit:k(kline, -1, 0)
  jit:k = jitter(0.5, 3, 8)
  pit:k = kcps * semitone((kline * gfall + jit) * (1 - gmono))
  abuzz:a = gbuzz(1, pit, 50, 1, 0.85, 3)
  anoise:a = rand:a(1, 2)
  src:a = abuzz * kav * gvoice + anoise * kah * ghiss * 0.5
  mouth:a = Mouth3(src, kf1, kf2, kf3)
  hiss:a = butterbp(anoise, kff + 100, 1800)
  aout:a = mouth * 4 + hiss * kaf * ghiss
  env:k = madsr:k(0.005, 0.1, 1, i(grel))
  gaL = gaL + aout * env * amp
  gaR = gaR + aout * env * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  word:k = Control("word", 3)
  gword = int(word * 5 + 0.5)
  speed:k = Control("speed", 4)
  gspeed = 0.3 * 10^speed
  glide:k = Control("glide", 5)
  gglide = 2 * 60^glide
  size:k = Control("size", 7)
  gsize = 0.8 + size * 0.7
  kvoice:k = Control("voice", 8)
  gvoice = kvoice
  hiss:k = Control("hiss", 9)
  ghiss = hiss
  mono:k = Control("mono", 10)
  gmono = mono
  fall:k = Control("fall", 11)
  gfall = fall * 12
  rel:k = Control("rel", 12)
  grel = 0.02 * 100^rel
  cho:k = Control("cho", 13)
  gcho = cho
  del:k = Control("del", 14)
  gdel = del
  dtime:k = Control("dtime", 15)
  gdtime = 30 + dtime * 870
  rev:k = Control("rev", 16)
  grev = rev
endin

instr 95                                                  // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Space aL, aR, gcho, gdel, gdtime, grev
  outs tanh(aL), tanh(aR)                                 // tanh keeps a full chord from clipping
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
