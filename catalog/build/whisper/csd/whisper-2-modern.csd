<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// whisper-2-modern.csd: Words
// Step 2 of 3: Build a whisper. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "say"
chnset 21, "cc_say"
chnset 0.477, "speed"
chnset 22, "cc_speed"
chnset 0.417, "size"
chnset 24, "cc_size"
chnset 0.6, "sharp"
chnset 25, "cc_sharp"
chnset 0.438, "rel"
chnset 28, "cc_rel"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
say:i = chnget:i("say")
gksay@global:k init int(say * 3 + 0.5)
speed:i = chnget:i("speed")
gspeed@global:k init 0.3 * 10^speed
size:i = chnget:i("size")
gsize@global:k init 0.8 + size * 0.6
sharp:i = chnget:i("sharp")
gsharp@global:k init sharp
rel:i = chnget:i("rel")
grel@global:k init 0.05 * 60^rel

// the function tables
// formants of the sounds we need: F1, F2, F3, the level of the air, the hiss, its pitch, length in ms
gsnd@global:i = ftgen(20, 0, 128, -2,
  500, 1500, 2500, 0, 0, 0, 70, 0, 640, 1190, 2390, 1, 0, 0, 130, 0,
  450, 880, 2300, 1, 0, 0, 170, 0, 270, 2290, 3010, 1, 0, 0, 150, 0,
  300, 870, 2240, 0.9, 0, 0, 150, 0, 530, 1840, 2480, 1, 0, 0, 130, 0,
  390, 1990, 2550, 1, 0, 0, 100, 0, 300, 1700, 2600, 0, 0.7, 6500, 150, 0,
  300, 1900, 2500, 0.2, 0.6, 2000, 60, 0, 400, 1700, 2600, 0.1, 0.8, 4300, 50, 0,
  300, 1200, 2300, 0.35, 0.1, 1000, 80, 0, 480, 1300, 1700, 0.9, 0, 0, 170, 0,
  500, 1500, 2500, 0.7, 0.1, 1500, 80, 0, 300, 1300, 2500, 0.15, 0.2, 5500, 90, 0,
  320, 1000, 2600, 0.7, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0)
// 0 pause 1 u 2 o 3 ee 4 oo 5 e 6 i 7 s 8 k 9 t 10 m 11 er 12 h 13 th 14 l
gisay@global:i = ftgen(21, 0, 64, -2,
  8, 1, 10, 0, 8, 14, 2, 7, 11, 0, 0, 0, 0, 0, -1, 0,
  12, 4, 0, 6, 7, 0, 13, 5, 11, 0, 0, 0, 0, -1, 0, 0,
  7, 3, 8, 11, 6, 9, 7, 0, 7, 3, 8, 11, 6, 9, 7, -1,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1)
gspe@global:i = ftgen(22, 0, 0, 1, "speech1.aiff", 0, 0, 0)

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

// a mouth for air
opcode Airmouth(ain:a, k1:k, k2:k, k3:k):a
  a1:a = reson(ain, k1 * gsize, 110, 1)
  a2:a = reson(ain, k2 * gsize, 130, 1)
  a3:a = reson(ain, k3 * gsize, 190, 1)
  aout:a = a1 * 0.6 + a2 + a3 * 0.8
  xout aout
endop

// reads the sentence, one sound after the other
opcode Speaker(iseed:i):a
  kn:k init 0
  kt:k init -iseed * 900
  kph:k = table:k(gksay * 16 + kn, 21)
  if kph < 0 then
  kn = 0
  kt = -700  // a pause, and again
  kph = 0
  endif
  kln:k = table:k(kph * 8 + 6, 20)
  kt = kt + 1000 * ksmps / sr * gspeed * (1 + iseed * 0.1)
  if kt > kln then
  kt = 0
  kn = kn + 1
  endif
  kp2:k = (kt < 0 ? 0 : kph)
  kf1:k = table:k(kp2 * 8, 20)
  kf2:k = table:k(kp2 * 8 + 1, 20)
  kf3:k = table:k(kp2 * 8 + 2, 20)
  kav:k = table:k(kp2 * 8 + 3, 20)
  khs:k = table:k(kp2 * 8 + 4, 20)
  khf:k = table:k(kp2 * 8 + 5, 20)
  kf1 = portk(kf1, 0.025, 500)
  kf2 = portk(kf2, 0.025, 1500)
  kf3 = portk(kf3, 0.025, 2500)
  kav = portk(kav, 0.012)
  khs = portk(khs, 0.007)
  noi:a = rand:a(1, 2)
  vow:a = Airmouth(noi * kav, kf1, kf2, kf3)
  his:a = butterbp(noi, khf + 200, 2200)
  aout:a = vow * 2.2 + his * khs * gsharp * 0.8
  xout aout
endop

// takes the voice out of a recording: only the air remains
opcode Hush(iseed:i):a
  spe:a = poscil3:a(3, gspeed * sr / ftlen(22), 22, frac(iseed * 0.23))
  noi:a = rand:a(1, 2)
  fvox:f = pvsanal(spe, 1024, 256, 1024, 1)
  fair:f = pvsanal(noi, 1024, 256, 1024, 1)
  fhsh:f = pvsfilter(fair, fvox, 1, 30)
  aout:a = pvsynth(fhsh)
  aout = butterhp(aout, 500)
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  if gksay == 3 then
  wsp:a = Hush(0)
  else
  wsp = Speaker(0)
  endif
  env:k = madsr:k(0.03, 0.1, 1, i(grel))
  gaL = gaL + wsp * env * amp
  gaR = gaR + wsp * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  say:k = Control("say", 3)
  gksay = int(say * 3 + 0.5)
  speed:k = Control("speed", 4)
  gspeed = 0.3 * 10^speed
  size:k = Control("size", 6)
  gsize = 0.8 + size * 0.6
  sharp:k = Control("sharp", 7)
  gsharp = sharp
  rel:k = Control("rel", 10)
  grel = 0.05 * 60^rel
endin

instr 95                              // the output for all notes together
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
