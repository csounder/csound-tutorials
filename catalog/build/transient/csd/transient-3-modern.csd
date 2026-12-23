<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// transient-3-modern.csd: Only a part of it
// Step 3 of 3: Build a transient shaper. Modern (Csound 7) style.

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
chnset 0.8, "atk"
chnset 23, "cc_atk"
chnset 0.5, "sus"
chnset 24, "cc_sus"
chnset 0.564, "speed"
chnset 25, "cc_speed"
chnset 0, "where"
chnset 26, "cc_where"
chnset 0.354, "split"
chnset 27, "cc_split"
chnset 0.3, "clip"
chnset 28, "cc_clip"
chnset 1, "learn"                                // 1 = not learning

gaL@global:a init 0                              // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                             // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                     // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
src:i = chnget:i("src")
gksrc@global:k init int(src * 3 + 0.5)
mix:i = chnget:i("mix")
gmix@global:k init mix
atk:i = chnget:i("atk")
gatk@global:k init -1 + atk * 2
sus:i = chnget:i("sus")
gsus@global:k init -1 + sus * 2
speed:i = chnget:i("speed")
gspeed@global:k init 1 * 40^speed
where:i = chnget:i("where")
gwhere@global:k init int(where * 2 + 0.5)
split:i = chnget:i("split")
gsplit@global:k init 100 * 50^split
iclip:i = chnget:i("clip")
gclip@global:k init iclip

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4)  // the numbers of the recordings
gdru@global:i = ftgen(2, 0, 0, 1, "drumloop.aif", 0, 0, 0)
ggui@global:i = ftgen(3, 0, 0, 1, "guitar.aif", 0, 0, 0)
gspe@global:i = ftgen(4, 0, 0, 1, "speech1.aiff", 0, 0, 0)
ggan@global:i = ftgen(5, 0, 4, -2, 1, 1.1, 1.3, 2.4) // their levels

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

// two followers: their difference says whether a note begins or ends
opcode Shape(ain:a):a
  af1:a = follow2(ain, 0.0005, 0.06)
  af2:a = follow2(ain, i(gspeed) / 1000, 0.06)
  as1:a = follow2(ain, 0.002, 0.03)
  as2:a = follow2(ain, 0.002, 0.4)
  rise:k = downsamp((af1 - af2) / (af1 + 0.0005))
  fall:k = downsamp((as2 - as1) / (as2 + 0.0005))
  rise = limit:k(rise, 0, 1)
  fall = limit:k(fall, 0, 1)
  kdb:k = rise * gatk * 18 + fall * gsus * 18
  kgain:k = portk(ampdb(kdb), 0.001)
  aout:a = ain * kgain
  xout aout
endop

instr 1                                          // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                           // from -1 to 1
  kcps:k = icps * semitone(bend * 2)             // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
endin

instr 90                                         // reads the MIDI controllers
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
  atk:k = Control("atk", 5)
  gatk = -1 + atk * 2
  sus:k = Control("sus", 6)
  gsus = -1 + sus * 2
  speed:k = Control("speed", 7)
  gspeed = 1 * 40^speed
  where:k = Control("where", 8)
  gwhere = int(where * 2 + 0.5)
  split:k = Control("split", 9)
  gsplit = 100 * 50^split
  kclip:k = Control("clip", 10)
  gclip = kclip
endin

instr 95                                         // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  alL:a = butterlp(aL, gsplit)
  alR:a = butterlp(aR, gsplit)
  ahL:a = aL - alL
  ahR:a = aR - alR
  if gwhere == 0 then
  awL:a = Shape(aL)
  awR:a = Shape(aR)
  elseif gwhere == 1 then
  as1:a = Shape(alL)
  as2:a = Shape(alR)
  awL = as1 + ahL
  awR = as2 + ahR
  else
  as1 = Shape(ahL)
  as2 = Shape(ahR)
  awL = as1 + alL
  awR = as2 + alR
  endif
  kc:k = 1 + gclip * 4
  awL = tanh(awL * kc) / (kc^0.7)
  awR = tanh(awR * kc) / (kc^0.7)
  aL = aL * (1 - gmix) + awL * gmix
  aR = aR * (1 - gmix) + awR * gmix
  outs tanh(aL), tanh(aR)                        // tanh keeps the peaks from clipping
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
