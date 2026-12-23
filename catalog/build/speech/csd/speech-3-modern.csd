<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// speech-3-modern.csd: A table of phonemes
// Step 3 of 5: Build a speech synthesizer. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.238, "phon"
chnset 24, "cc_phon"
chnset 0.286, "size"
chnset 25, "cc_size"
chnset 1, "voice"
chnset 26, "cc_voice"
chnset 1, "hiss"
chnset 27, "cc_hiss"
chnset 0.438, "rel"
chnset 15, "cc_rel"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
phon:i = chnget:i("phon")
gphon@global:k init int(phon * 21 + 0.5)
size:i = chnget:i("size")
gsize@global:k init 0.8 + size * 0.7
ivoice:i = chnget:i("voice")
gvoice@global:k init ivoice
hiss:i = chnget:i("hiss")
ghiss@global:k init hiss
rel:i = chnget:i("rel")
grel@global:k init 0.02 * 100^rel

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

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  kph:k = gphon + 1                                       // the number of the phoneme
  kf1:k = table:k(kph, 10)
  kf2:k = table:k(kph, 11)
  kf3:k = table:k(kph, 12)
  kav:k = table:k(kph, 13)
  kah:k = table:k(kph, 14)
  kaf:k = table:k(kph, 15)
  kff:k = table:k(kph, 16)
  abuzz:a = gbuzz(1, kcps, 50, 1, 0.85, 3)
  anoise:a = rand:a(1, 2)
  src:a = abuzz * kav * gvoice + anoise * kah * ghiss * 0.5 // voice and breath go through the mouth
  mouth:a = Mouth3(src, kf1, kf2, kf3)
  hiss:a = butterbp(anoise, kff + 100, 1800)              // the hiss is made at the teeth
  aout:a = mouth * 4 + hiss * kaf * ghiss
  env:k = madsr:k(0.01, 0.1, 1, i(grel))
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
  phon:k = Control("phon", 6)
  gphon = int(phon * 21 + 0.5)
  size:k = Control("size", 7)
  gsize = 0.8 + size * 0.7
  kvoice:k = Control("voice", 8)
  gvoice = kvoice
  hiss:k = Control("hiss", 9)
  ghiss = hiss
  rel:k = Control("rel", 12)
  grel = 0.02 * 100^rel
endin

instr 95                                                  // the output for all notes together
  outs tanh(gaL * gvolume * gvolume * 2), tanh(gaR * gvolume * gvolume * 2) // tanh keeps a full chord from clipping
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
