<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// insects-3-modern.csd: The cricket and the cicada
// Step 3 of 4: Build bees, crickets and cicadas. Modern (Csound 7) style.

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
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  rel:k = kcps / 261.626              // middle c is the normal size
  if gkind < 3 then
  bug:a = Wings(rel, 0)
  elseif gkind == 3 then
  bug = Cricket(rel, 0)
  else
  bug = Cicada(rel, 0)
  endif
  env:k = madsr:k(0.05, 0.1, 1, 0.3)
  gaL = gaL + bug * env * amp
  gaR = gaR + bug * env * amp
endin

instr 90                              // reads the MIDI controllers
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
