<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// sirens-2-modern.csd: Seven sirens
// Step 2 of 3: Build sirens and alarms. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "kind"
chnset 21, "cc_kind"
chnset 0.545, "low"
chnset 22, "cc_low"
chnset 0.465, "high"
chnset 23, "cc_high"
chnset 0.523, "rate"
chnset 24, "cc_rate"
chnset 0.6, "horn"
chnset 25, "cc_horn"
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
gkind@global:k init int(kind * 6 + 0.5)
low:i = chnget:i("low")
glow@global:k init 200 * 7.5^low
high:i = chnget:i("high")
ghigh@global:k init 600 * 6.66667^high
rate:i = chnget:i("rate")
grate@global:k init 0.3 * 10^rate
horn:i = chnget:i("horn")
ghorn@global:k init horn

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

// seven ways to wake you
opcode Siren(krel:k):a
  kt:k = timeinsts()
  kt = kt * grate
  klo:k = glow * krel
  khi:k = ghigh * krel
  amp:k = 1
  shp:k = 0.4
  if gkind == 0 then      // wail
  kph:k = frac(kt * 0.22)
  kup:k = (kph < 0.35 ? (kph / 0.35)^0.6 : ((1 - kph) / 0.65)^1.3)
  elseif gkind == 1 then  // yelp
  kph = frac(kt * 3.2)
  kup = (kph < 0.5 ? kph * 2 : 2 - kph * 2)
  elseif gkind == 2 then  // high and low, as in europe: a fourth
  kup = (frac(kt * 0.55) < 0.5 ? 0 : 1)
  klo = 435 * krel
  khi = 580 * krel
  elseif gkind == 3 then  // air raid: a heavy wheel
  kph = frac(kt * 0.09)
  kup = (kph < 0.5 ? 1 - exp(-kph * 9) : exp(-(kph - 0.5) * 6))
  klo = 150 * krel
  khi = 460 * krel
  elseif gkind == 4 then  // smoke: three beeps and a pause
  kph = frac(kt * 0.25) * 4
  kup = 1
  khi = 3150 * krel
  amp = (kph < 3 && frac(kph) < 0.5 ? 1 : 0)
  elseif gkind == 5 then  // alarm clock: four beeps
  kph = frac(kt)
  kup = 1
  khi = 2048 * krel
  amp = (kph < 0.5 && frac(kph * 8) < 0.5 ? 1 : 0)
  else                     // red alert on a spaceship
  kph = frac(kt * 0.7)
  kup = kph
  klo = 330 * krel
  khi = 880 * krel
  amp = (kph < 0.8 ? 1 : 0)
  endif
  kf:k = klo * ((khi / klo)^kup)
  kf = portk(kf, 0.004, 400)
  amp = portk(amp, 0.003)
  a1:a = vco2(0.6, kf, 2, shp)
  a2:a = vco2(0.25, kf * 2.003, 2, 0.3)
  aout:a = (a1 + a2 * (gkind == 3 ? 1.4 : 0.3)) * amp
  hrn:a = butterbp(aout, 1500, 1700) // a horn loudspeaker on the roof
  hrn = tanh(hrn * 3) * 0.6
  aout = aout * (1 - ghorn) + hrn * ghorn
  xout aout
endop

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  sir:a = Siren(kcps / 261.626)
  env:k = madsr:k(0.03, 0.1, 1, 0.1)
  gaL = gaL + sir * env * amp
  gaR = gaR + sir * env * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  kind:k = Control("kind", 3)
  gkind = int(kind * 6 + 0.5)
  low:k = Control("low", 4)
  glow = 200 * 7.5^low
  high:k = Control("high", 5)
  ghigh = 600 * 6.66667^high
  rate:k = Control("rate", 6)
  grate = 0.3 * 10^rate
  horn:k = Control("horn", 7)
  ghorn = horn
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
