<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// drums-2-modern.csd: The snare
// Step 2 of 5: Build a drum machine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.428, "ktune"
chnset 21, "cc_ktune"
chnset 0.572, "kdec"
chnset 22, "cc_kdec"
chnset 0.4, "kclk"
chnset 23, "cc_kclk"
chnset 0.404, "stune"
chnset 24, "cc_stune"
chnset 0.462, "sdec"
chnset 25, "cc_sdec"
chnset 0.6, "snap"
chnset 26, "cc_snap"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
ktune:i = chnget:i("ktune")
gktune@global:k init 30 * 3^ktune
kdec:i = chnget:i("kdec")
gkdec@global:k init 0.05 * 30^kdec
kclk:i = chnget:i("kclk")
gkclk@global:k init kclk
stune:i = chnget:i("stune")
gstune@global:k init 120 * 2.91667^stune
sdec:i = chnget:i("sdec")
gsdec@global:k init 0.05 * 16^sdec
snap:i = chnget:i("snap")
gsnap@global:k init snap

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

// kick: a sine that falls, and a click
instr 11
  p3 = i(gkdec) * 3
  fall:k = expon:k(1, 0.045, 0.01)
  frq:k = i(gktune) * (1 + 4 * fall)
  amp:a = expon:a(1, i(gkdec), 0.05)
  skin:a = poscil:a(amp, frq)
  click:a = expon:a(1, 0.004, 0.001)
  anoise:a = rand:a(click, 2)
  aout:a = tanh((skin + anoise * i(gkclk) * 0.5) * 1.6) * p4 * 0.8
  end:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  gaL = gaL + aout * end
  gaR = gaR + aout * end
endin

// snare: two modes of the skin, and the noise of the wires
instr 12
  p3 = i(gsdec) * 3
  env:a = expon:a(1, i(gsdec), 0.05)
  body:a = expon:a(1, 0.06, 0.05)
  a1:a = poscil:a(body, i(gstune))
  a2:a = poscil:a(body * 0.6, i(gstune) * 1.78)
  anoise:a = rand:a(1, 2)
  anoise = butterhp(anoise, 1400)
  anoise = butterlp(anoise, 9000)
  aout:a = ((a1 + a2) * (1 - i(gsnap) * 0.6) + anoise * env * i(gsnap) * 1.1) * p4 * 0.55
  end:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  gaL = gaL + aout * end
  gaR = gaR + aout * end
endin

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(1)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  note:i = int(12 * (octcps(icps) - 8) + 60.5) // the number of the key
  key:i = note % 12                   // C IS 0
  vel:i = amp
  if key == 0 then
  event_i "i", 11, 0, 1, vel
  elseif key == 2 || key == 1 then
  event_i "i", 12, 0, 1, vel
  endif
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  ktune:k = Control("ktune", 3)
  gktune = 30 * 3^ktune
  kdec:k = Control("kdec", 4)
  gkdec = 0.05 * 30^kdec
  kclk:k = Control("kclk", 5)
  gkclk = kclk
  stune:k = Control("stune", 6)
  gstune = 120 * 2.91667^stune
  sdec:k = Control("sdec", 7)
  gsdec = 0.05 * 16^sdec
  snap:k = Control("snap", 8)
  gsnap = snap
endin

instr 95                              // the output for all notes together
  aL:a = gaL * gvolume * gvolume * 2
  aR:a = gaR * gvolume * gvolume * 2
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
