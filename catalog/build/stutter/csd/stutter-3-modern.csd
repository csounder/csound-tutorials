<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// stutter-3-modern.csd: Every piece is a note
// Step 3 of 3: Build a stutter edit. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.333, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 0.492, "bpm"
chnset 23, "cc_bpm"
chnset 0.333, "on"
chnset 24, "cc_on"
chnset 0.4, "chance"
chnset 25, "cc_chance"
chnset 0.5, "len"
chnset 26, "cc_len"
chnset 0, "accel"
chnset 27, "cc_accel"
chnset 0.5, "fall"
chnset 28, "cc_fall"
chnset 0.2, "fade"
chnset 14, "cc_fade"
chnset 0.5, "filt"
chnset 15, "cc_filt"
chnset 0.889, "gate"
chnset 16, "cc_gate"
chnset 1, "learn"                                     // 1 = not learning

gaL@global:a init 0                                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
src:i = chnget:i("src")
gksrc@global:k init int(src * 3 + 0.5)
mix:i = chnget:i("mix")
gmix@global:k init mix
bpm:i = chnget:i("bpm")
gbpm@global:k init 60 + bpm * 120
ion:i = chnget:i("on")
gkon@global:k init int(ion * 3 + 0.5)
chance:i = chnget:i("chance")
gchance@global:k init chance
len:i = chnget:i("len")
gklen@global:k init int(len * 4 + 0.5)
accel:i = chnget:i("accel")
gaccel@global:k init accel
fall:i = chnget:i("fall")
gfall@global:k init -24 + fall * 48
fade:i = chnget:i("fade")
gfade@global:k init fade
filt:i = chnget:i("filt")
gfilt@global:k init -1 + filt * 2
gate:i = chnget:i("gate")
ggate@global:k init 0.1 + gate * 0.9

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)       // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4)  // their levels
gilen@global:i = ftgen(11, 0, 8, -2, 1, 0.5, 0.25, 0.125, 0.0625) // note lengths in beats
gbuf@global:i = ftgen(12, 0, 262144, -7, 0, 262144, 0) // the memory: almost six seconds
gaS@global:a init 0                                   // the pieces come here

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

// four sounds to work with. middle c plays a recording at its own speed
opcode Source(kcps:k):a
  src:i = i(gksrc)
  if src == 0 then  // a synthesizer
  a1:a = vco2(0.5, kcps)
  a2:a = vco2(0.5, kcps * 1.004)
  kcf:k = expsegr:k(5000, 0.5, 900, 0.3, 300)
  aout:a = moogladder(a1 + a2, kcf, 0.3)
  else              // a recording in a loop
  ifn:i = table:i(src, 1)
  aph:a = phasor:a(kcps / 261.626 * ftsr(ifn) / ftlen(ifn))
  aout = table3:a(aph, ifn, 1)
  endif
  lev:i = table:i(src, 5)
  aout = aout * lev
  xout aout
endop

// plays one piece of the memory
instr 10
  ist:i = p4
  rat:i = p5
  aline:a = line:a(0, 1, sr * rat)
  rep:a = table3:a(aline + ist, 12, 0, 0, 1)
  if p7 > 0 then
  rep = butterhp(rep, 100 * (40^p7))
  elseif p7 < 0 then
  rep = butterlp(rep, 12000 * (40^p7))
  endif
  env:a = linseg:a(0, 0.002, 1, p3 - 0.006, 1, 0.004, 0)
  gaS = gaS + rep * env * p6
endin

instr 1                                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                  // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
endin

instr 90                                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  src:k = Control("src", 3)
  gksrc = int(src * 3 + 0.5)
  mix:k = Control("mix", 4)
  gmix = mix
  bpm:k = Control("bpm", 5)
  gbpm = 60 + bpm * 120
  kon:k = Control("on", 6)
  gkon = int(kon * 3 + 0.5)
  chance:k = Control("chance", 7)
  gchance = chance
  len:k = Control("len", 8)
  gklen = int(len * 4 + 0.5)
  accel:k = Control("accel", 9)
  gaccel = accel
  fall:k = Control("fall", 10)
  gfall = -24 + fall * 48
  fade:k = Control("fade", 11)
  gfade = fade
  filt:k = Control("filt", 12)
  gfilt = -1 + filt * 2
  gate:k = Control("gate", 13)
  ggate = 0.1 + gate * 0.9
endin

instr 95                                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  ilen:i = 262144
  aw:a = phasor:a(sr / ilen)                          // the recording head never stops
  tablew (aL + aR) * 0.5, aw, 12, 1
  kwr:k = downsamp(aw)
  beat:k = phasor:k(gbpm / 60)
  old:k init 0
  tick:k = (beat < old ? 1 : 0)
  old = beat
  kcount:k init 0
  kon:k init 0
  kstart:k init 0
  if tick == 1 then
  kcount = (kcount + 1) % 4
  dice:k = random:k(0, 1)
  kon = (gkon == 3 || (gkon == 1 && kcount == 3) || (gkon == 2 && dice < gchance) ? 1 : 0)
  kstart = kwr * ilen                                 // remember where the beat began
  endif
  klen:k = table:k(gklen, 11)
  num:k init 0                                        // which repetition is this?
  wait:k init 0
  if tick == 1 then
  num = 0
  wait = 0
  endif
  wait = wait - 1 / kr
  if kon == 1 && wait <= 0 then
  all:k = 1 / klen
  kgo:k = num / all                                   // from 0 to 1 during the beat
  kls:k = klen * 60 / gbpm * (1 - gaccel * 0.8 * kgo)
  event "i", 10, 0, kls * ggate, kstart, semitone(gfall * kgo), 1 - gfade * 0.8 * kgo, gfilt * kgo
  wait = wait + kls
  num = num + 1
  endif
  kx:k = portk(kon, 0.003)
  awL:a = aL * (1 - kx) + gaS
  awR:a = aR * (1 - kx) + gaS
  gaS = 0
  aL = aL * (1 - gmix) + awL * gmix
  aR = aR * (1 - gmix) + awR * gmix
  outs tanh(aL), tanh(aR)                             // tanh keeps the peaks from clipping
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
