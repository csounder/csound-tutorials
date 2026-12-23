<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// insects-4-modern.csd: A summer night
// Step 4 of 4: Build bees, crickets and cicadas. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.75, "kind"
chnset 21, "cc_kind"
chnset 0.4, "nerv"
chnset 22, "cc_nerv"
chnset 0.6, "near"
chnset 23, "cc_near"
chnset 0.567, "temp"
chnset 24, "cc_temp"
chnset 0.286, "puls"
chnset 25, "cc_puls"
chnset 0.429, "many"
chnset 26, "cc_many"
chnset 0.15, "dist"
chnset 27, "cc_dist"
chnset 0.2, "room"
chnset 28, "cc_room"
chnset 1, "learn"         // 1 = not learning

gaL@global:a init 0       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
kind:i = chnget:i("kind")
gkind@global:k init int(kind * 4 + 0.5)
nerv:i = chnget:i("nerv")
gnerv@global:k init nerv
near:i = chnget:i("near")
gnear@global:k init near
temp:i = chnget:i("temp")
gtemp@global:k init 5 + temp * 30
puls:i = chnget:i("puls")
gpuls@global:k init 1 + puls * 7
many:i = chnget:i("many")
gmany@global:k init 1 + many * 7
dist:i = chnget:i("dist")
gdist@global:k init dist
room:i = chnget:i("room")
groom@global:k init room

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

// wings. the kind decides how fast they beat
opcode Wings(krel:k, iseed:i):a
  base:k = (gkind == 1 ? 170 : (gkind == 2 ? 480 : 225))
  wob:k = jspline:k(gnerv * 0.12, 1, 6)
  drift:k = jspline:k(0.03, 0.1, 0.5)
  frq:k = base * krel * (1 + wob + drift) * (1 + iseed * 0.03)
  aw1:a = vco2(1, frq)
  aw2:a = vco2(0.6, frq * 2.01, 2, 0.3)
  rough:a = rand:a(0.25, 2)
  abuzz:a = (aw1 + aw2) * (0.85 + rough)
  aout:a = resonx(abuzz, frq * 4, frq * 4, 1, 1)
  aout = aout * 0.25 + abuzz * 0.12
  xout aout
endop

// it flies around your head
opcode Flight(ain:a, kspd:k, iph:i):(a,a)
  kx:k = jspline:k(1, 0.15, 0.15 + kspd)
  ky:k = jspline:k(1, 0.15, 0.15 + kspd)
  kd:k = sqrt(kx * kx + ky * ky)
  lev:k = 1 / (1 + gnear * (kd * 4 + 0.2))
  apan:a = interp(0.5 + limit(kx, -1, 1) * 0.48)
  dop:a = vdelay3(ain, a(portk(2 + kd * 4 * gnear, 0.05)), 30) // a little doppler
  dop = butterlp(dop, 1500 + 9000 * lev)
  aoL:a = dop * lev * sqrt(1 - apan)
  aoR:a = dop * lev * sqrt(apan)
  xout aoL, aoR
endop

// one cricket. its clock is the temperature
opcode Cricket(krel:k, iseed:i):a
  chirp:k = (gtemp + 2) / 8 * (1 + iseed * 0.04)  // chirps in a second: amos dolbear wrote this law in 1897
  kph:k = phasor:k(chirp, iseed * 0.37)
  kn:k = int(gpuls + 0.5)
  kin:k = kph / 0.55
  kp:k = frac(kin * kn)
  pul:k = (kin < 1 ? sin(kp * 3.14159)^1.5 : 0)
  pul = portk(pul, 0.001)
  frq:k = 4600 * krel * (1 + iseed * 0.017)
  bend:k = frq * (1 - 0.02 * kp)
  a1:a = poscil:a(pul, bend)
  a2:a = poscil:a(pul * 0.12, bend * 2)
  aout:a = (a1 + a2) * 0.6
  xout aout
endop

// one cicada: a drum that clicks 200 times a second
opcode Cicada(krel:k, iseed:i):a
  krt:k = 210 * krel * (1 + iseed * 0.05)
  pls:a = vco2(1, krt, 2, 0.12)
  noi:a = rand:a(1, 2)
  src:a = (pls * 0.5 + 0.5) * noi
  aout:a = reson(src, 5200 * krel, 900, 1)
  ou2:a = reson(src, 7400 * krel, 1200, 1)
  swell:k = poscil:k(0.35, 0.13 + iseed * 0.03)
  aout = (aout + ou2 * 0.5) * (0.6 + swell) * 0.7
  xout aout
endop

// a meadow: every insect calls the next one
opcode Meadow(krel:k, inum:i):(a,a)
  if gkind < 3 then
  bug:a = Wings(krel, inum)
  elseif gkind == 3 then
  bug = Cricket(krel, inum)
  else
  bug = Cicada(krel, inum)
  endif
  kon:k = limit:k(gmany - inum, 0, 1)
  lev:k = kon / (1 + inum * 0.35)
  ipan:i = frac(0.5 + inum * 0.382)
  aoL:a = bug * lev * sqrt(1 - ipan)
  aoR:a = bug * lev * sqrt(ipan)
  if inum < 7 then
  anL:a, anR:a Meadow krel, inum + 1
  aoL = aoL + anL
  aoR = aoR + anR
  endif
  xout aoL, aoR
endop

// far away means softer, darker, and more echo than sound
opcode Place(aL:a, aR:a):(a,a)
  kcf:k = 18000 * (0.06^gdist)
  adL:a = butterlp(aL, kcf)
  adR:a = butterlp(aR, kcf)
  lev:k = 1 - gdist * 0.75
  arL:a, arR:a reverbsc aL, aR, 0.7 + groom * 0.24, 9000 - gdist * 5000
  aoL:a = adL * lev + arL * groom * (0.4 + gdist * 0.6)
  aoR:a = adR * lev + arR * groom * (0.4 + gdist * 0.6)
  xout aoL, aoR
endop

instr 1                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()    // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  rel:k = kcps / 261.626  // middle c is the normal size
  aL:a, aR:a Meadow rel, 0
  env:k = madsr:k(0.4, 0.1, 1, 0.6)
  gaL = gaL + aL * env * 0.6 * amp
  gaR = gaR + aR * env * 0.6 * amp
endin

instr 90                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 4 + 0.5)
  nerv:k = Control("nerv", 4)
  gnerv = nerv
  near:k = Control("near", 5)
  gnear = near
  temp:k = Control("temp", 6)
  gtemp = 5 + temp * 30
  puls:k = Control("puls", 7)
  gpuls = 1 + puls * 7
  many:k = Control("many", 8)
  gmany = 1 + many * 7
  dist:k = Control("dist", 9)
  gdist = dist
  room:k = Control("room", 10)
  groom = room
endin

instr 95                  // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
  aL, aR Place aL, aR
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
