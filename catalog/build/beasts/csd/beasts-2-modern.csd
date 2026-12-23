<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// beasts-2-modern.csd: Throat and mouth
// Step 2 of 4: Build a roaring monster. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.487, "growl"
chnset 22, "cc_growl"
chnset 0.5, "air"
chnset 23, "cc_air"
chnset 0.8, "gape"
chnset 24, "cc_gape"
chnset 0.5, "rage"
chnset 25, "cc_rage"
chnset 0.333, "size"
chnset 26, "cc_size"
chnset 0.63, "len"
chnset 27, "cc_len"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
growl:i = chnget:i("growl")
ggrowl@global:k init 12 * 7.5^growl
air:i = chnget:i("air")
gair@global:k init air
gape:i = chnget:i("gape")
ggape@global:k init gape
rage:i = chnget:i("rage")
grage@global:k init rage
size:i = chnget:i("size")
gsize@global:k init 0.5 + size * 1.5
len:i = chnget:i("len")
glen@global:k init 0.4 * 15^len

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

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  len:i = i(glen)
  push:k = linseg:k(0, len * 0.12, 1, len * 0.4, 0.85, len * 0.48, 0, 1, 0) // the lungs
  jit:k = jspline:k(0.25, 3, 15)
  grw:k = ggrowl * kcps / 261.626 * (0.6 + 0.7 * push) * (1 + jit)
  pls:a = mpulse(1, 1 / grw)
  pls = butterlp(pls, 2500)
  noi:a = rand:a(1, 2)
  src:a = pls * 14 * (1 - gair * 0.6) + noi * gair * 0.35
  kop:k = push * ggape                                    // pressure opens the mouth
  a1:a = reson(src, (180 + 420 * kop) / gsize, 90, 1)
  a2:a = reson(src, (520 + 800 * kop) / gsize, 150, 1)
  a3:a = reson(src, (1500 + 1200 * kop) / gsize, 350, 1)
  body:a = a1 * 1.4 + a2 + a3 * 0.6
  kdr:k = 1 + grage * 14
  body = tanh(body * kdr) / (kdr^0.35)
  aout:a = body * push * 0.8
  gaL = gaL + aout * amp
  gaR = gaR + aout * amp
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  growl:k = Control("growl", 4)
  ggrowl = 12 * 7.5^growl
  air:k = Control("air", 5)
  gair = air
  gape:k = Control("gape", 6)
  ggape = gape
  rage:k = Control("rage", 7)
  grage = rage
  size:k = Control("size", 8)
  gsize = 0.5 + size * 1.5
  len:k = Control("len", 9)
  glen = 0.4 * 15^len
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
