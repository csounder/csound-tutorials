<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// guns-1-modern.csd: Shock and gas
// Step 1 of 3: Build guns and cannons. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.7, "snap"
chnset 22, "cc_snap"
chnset 0.6, "body"
chnset 23, "cc_body"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
snap:i = chnget:i("snap")
gsnap@global:k init snap
body:i = chnget:i("body")
gbody@global:k init body

// the function tables
// six weapons: length of the blast, its pitch, brightness, loudness of the machine
gguns@global:i = ftgen(20, 0, 64, -2,
  0.11, 160, 7000, 0.8, 0, 0, 0, 0, 0.2, 115, 10000, 0.6, 0, 0, 0, 0,
  0.1, 135, 8000, 1, 0, 0, 0, 0, 0.9, 48, 2200, 0.1, 0, 0, 0, 0,
  0.35, 85, 4500, 0.7, 0, 0, 0, 0, 0.3, 900, 9000, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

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

// one shot. p4 level, p5 weapon, p6 place
instr 10
  len:i = table:i(p5 * 8, 20)
  frq:i = table:i(p5 * 8 + 1, 20)
  bri:i = table:i(p5 * 8 + 2, 20)
  noi:a = rand:a(1, 2)
  if p5 == 5 then                                         // a laser: only a falling tone. there is no air in space
  kf:k = expon:k(3200, len, 130)
  env:a = expon:a(1, len, 0.01)
  al1:a = vco2(0.5, kf)
  al2:a = poscil:a(0.6, kf * 1.51)
  aout:a = (al1 + al2) * env
  else
  shk:a = linseg:a(0, 0.0002, 1, 0.0016, -0.8, 0.0015, 0, 1, 0) // the shock: up, down, and over
  snp:a = expon:a(1, 0.014, 0.001)
  abl:a = expon:a(1, len, 0.001)
  kfb:k = expon:k(frq * 2.6, len * 0.4, frq * 0.6)
  tum:a = poscil:a(abl, kfb)
  gas:a = butterlp(noi, bri * 0.55)
  gas = gas * abl
  aout = shk * i(gsnap) * 1.2 + noi * snp * i(gsnap) * 0.9 + (tum * 1.1 + gas * 1.3) * i(gbody)
  aout = tanh(aout * 2.4)
  endif
  end:a = linseg:a(1, p3 - 0.01, 1, 0.01, 0)
  aout = aout * p4 * end
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.9)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  event_i "i", 10, 0, 1, amp, 0, 0.5
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  snap:k = Control("snap", 4)
  gsnap = snap
  body:k = Control("body", 5)
  gbody = body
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
