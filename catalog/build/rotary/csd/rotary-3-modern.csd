<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// rotary-3-modern.csd: A horn on a motor
// Step 3 of 3: Build a tremolo and a rotary speaker. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "src"
chnset 21, "cc_src"
chnset 1, "mix"
chnset 22, "cc_mix"
chnset 1, "kind"
chnset 23, "cc_kind"
chnset 0.763, "rate"
chnset 24, "cc_rate"
chnset 0.7, "depth"
chnset 25, "cc_depth"
chnset 0, "wave"
chnset 26, "cc_wave"
chnset 1, "fast"
chnset 27, "cc_fast"
chnset 0.635, "heavy"
chnset 28, "cc_heavy"
chnset 0.517, "split"
chnset 14, "cc_split"
chnset 0.8, "mic"
chnset 15, "cc_mic"
chnset 0.3, "drive"
chnset 16, "cc_drive"
chnset 1, "learn"                         // 1 = not learning

gaL@global:a init 0                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
src:i = chnget:i("src")
gksrc@global:k init int(src * 3 + 0.5)
mix:i = chnget:i("mix")
gmix@global:k init mix
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 2 + 0.5)
rate:i = chnget:i("rate")
grate@global:k init 0.3 * 40^rate
depth:i = chnget:i("depth")
gdepth@global:k init depth
wave:i = chnget:i("wave")
gwave@global:k init wave
fast:i = chnget:i("fast")
gfast@global:k init int(fast * 2 + 0.5)
heavy:i = chnget:i("heavy")
gheavy@global:k init 0.1 * 50^heavy
split:i = chnget:i("split")
gsplit@global:k init 300 * 6.66667^split
mic:i = chnget:i("mic")
gmic@global:k init mic
drive:i = chnget:i("drive")
gdrive@global:k init drive

// the function tables
gisrc@global:i = ftgen(1, 0, 4, -2, 0, 2, 3, 4) // the numbers of the recordings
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

// one rotor, heard by one microphone
opcode Rotor(ain:a, kph:k, kdep:k, klev:k, kcol:k):a
  kx:k = cos(kph * 6.28318)                               // 1 when it looks at you
  del:a = interp(2 + kdep * (1 - kx))
  aout:a = vdelay3(ain, del, 20)                          // it comes and goes: doppler
  aout = aout * (1 - klev * (1 - kx) * 0.5)
  dark:a = butterlp(aout, 2500)
  aout = aout * (1 - kcol * (1 - kx) * 0.5) + dark * kcol * (1 - kx) * 0.5 // duller when it looks away
  xout aout
endop

instr 1                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.8)
  bend:k = pchbend:k()                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)      // two semitones up or down
  src:a = Source(kcps)
  env:k = madsr:k(0.003, 0.1, 1, 0.08)
  gaL = gaL + src * env * amp
  gaR = gaR + src * env * amp
endin

instr 90                                  // reads the MIDI controllers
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
  kind:k = Control("kind", 5)
  gkind = int(kind * 2 + 0.5)
  rate:k = Control("rate", 6)
  grate = 0.3 * 40^rate
  depth:k = Control("depth", 7)
  gdepth = depth
  wave:k = Control("wave", 8)
  gwave = wave
  fast:k = Control("fast", 9)
  gfast = int(fast * 2 + 0.5)
  heavy:k = Control("heavy", 10)
  gheavy = 0.1 * 50^heavy
  split:k = Control("split", 11)
  gsplit = 300 * 6.66667^split
  mic:k = Control("mic", 12)
  gmic = mic
  drive:k = Control("drive", 13)
  gdrive = drive
endin

instr 95                                  // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  klfo:k = poscil:k(1, grate)
  klfo = tanh(klfo * (1 + gwave * 12)) / tanh(1 + gwave * 12)
  k1:k = 1 - gdepth * (0.5 + 0.5 * klfo)
  k2:k = 1 - gdepth * (0.5 - 0.5 * klfo)  // when one goes up, the other goes down
  ain:a = (aL + aR) * 0.5
  low:a = butterlp(ain, gsplit)
  high:a = ain - low
  goal:k = (gfast == 0 ? 0 : (gfast == 1 ? 0.8 : 6.7))
  goa2:k = (gfast == 0 ? 0 : (gfast == 1 ? 0.7 : 5.8))
  horn:k = portk(goal, gheavy * 0.5, 6.7)
  drum:k = portk(goa2, gheavy, 5.8)       // the drum is heavier
  kp1:k = phasor:k(horn)
  kp2:k = phasor:k(-drum)
  kdr:k = 1 + gdrive * 6
  ain = tanh(ain * kdr) / (1 + gdrive * 2)
  low = butterlp(ain, gsplit)
  high = ain - low
  ah1:a = Rotor(high, kp1, 0.55 * gdepth, 0.75 * gdepth, 1)
  ah2:a = Rotor(high, frac(kp1 + 0.3 * gmic), 0.55 * gdepth, 0.75 * gdepth, 1)
  al1:a = Rotor(low, kp2, 0.25 * gdepth, 0.4 * gdepth, 0)
  al2:a = Rotor(low, frac(kp2 + 1 + 0.3 * gmic), 0.25 * gdepth, 0.4 * gdepth, 0)
  if gkind == 0 then
  awL:a = aL * k1
  awR:a = aR * k1
  elseif gkind == 1 then
  awL = low * k1 + high * k2
  awR = awL
  else
  awL = ah1 + al1
  awR = ah2 + al2
  endif
  aL = aL * (1 - gmix) + awL * gmix
  aR = aR * (1 - gmix) + awR * gmix
  outs tanh(aL), tanh(aR)                 // tanh keeps the peaks from clipping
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
