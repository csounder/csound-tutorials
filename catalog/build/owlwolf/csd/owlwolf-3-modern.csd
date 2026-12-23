<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// owlwolf-3-modern.csd: The howl
// Step 3 of 4: Build an owl and a wolf. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "who"
chnset 21, "cc_who"
chnset 0.25, "breath"
chnset 22, "cc_breath"
chnset 0.5, "dark"
chnset 23, "cc_dark"
chnset 0.455, "top"
chnset 24, "cc_top"
chnset 0.596, "lng"
chnset 25, "cc_lng"
chnset 0.4, "wav"
chnset 26, "cc_wav"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
who:i = chnget:i("who")
gwho@global:k init int(who * 2 + 0.5)
breath:i = chnget:i("breath")
gbreath@global:k init breath
dark:i = chnget:i("dark")
gdark@global:k init dark
top:i = chnget:i("top")
gtop@global:k init 3 + top * 11
lng:i = chnget:i("lng")
glng@global:k init 0.5 * 12^lng
wav:i = chnget:i("wav")
gwav@global:k init wav

// the function tables
gcos@global:i = ftgen(1, 0, 16384, 11, 1)                 // cosine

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

// one hoot. p4 level, p5 pitch, p6 place
instr 10
  move:k = linseg:k(0.94, 0.06, 1.02, p3 - 0.06, 0.95)
  env:a = linseg:a(0, 0.05, 1, p3 - 0.15, 0.8, 0.1, 0)
  a1:a = poscil:a(1, p5 * move)
  a2:a = poscil:a(0.12 * (1.2 - gdark), p5 * move * 2)
  a3:a = poscil:a(0.1 * (1.2 - gdark), p5 * move * 3)
  noi:a = pinker()
  abr:a = reson(noi, p5 * move, 60, 1)
  aout:a = (a1 + a2 + a3) * 0.6 + abr * gbreath * 1.4
  aout = aout * env * p4
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

// one howl. p4 level, p5 pitch, p6 place, p7 waver
instr 11
  top:i = p5 * semitone(i(gtop))
  kf:k = transeg:k(p5 * 0.7, 0.5, -3, top, p3 * 0.5, 0, top * 0.97, p3 * 0.5 - 0.5, 2, p5 * 0.75)
  wav:k = jspline:k(0.012 + 0.03 * gwav, 0.7, 4)
  vib:k = poscil:k(0.008 * gwav, 5.2)
  kbreak:k = linseg:k(1, 0.22 + p7, 1, 0.01, 1.06, 0.06, 1, 1, 1) // the voice breaks
  frq:k = kf * (1 + wav + vib) * kbreak
  src:a = gbuzz(1, frq, 18, 1, 0.45 * (1.3 - gdark * 0.7), 1)
  open:k = linseg:k(0, p3 * 0.3, 1, p3 * 0.4, 1, p3 * 0.3, 0) // the mouth: from u to a and back
  a1:a = reson(src, 380 + 280 * open, 130, 1)
  a2:a = reson(src, 800 + 350 * open, 160, 1)
  a3:a = reson(src, 2500, 250, 1)
  noi:a = pinker()
  abr:a = reson(noi, 900 + 500 * open, 500, 1)
  env:a = linseg:a(0, 0.25, 0.8, p3 * 0.5, 1, p3 * 0.5 - 0.25, 0)
  aout:a = (src * 0.25 + a1 * 1.6 + a2 + a3 * 0.3 + abr * gbreath * 0.5) * env * p4 * 0.8
  gaL = gaL + aout * sqrt(1 - p6)
  gaR = gaR + aout * sqrt(p6)
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  if i(gwho) == 0 then
  iow:i = 350 * icps / 261.626
  event_i "i", 10, 0, 0.18, amp * 0.7, iow, 0.5
  event_i "i", 10, 0.25, 0.16, amp * 0.7, iow, 0.5
  event_i "i", 10, 0.7, 0.5, amp, iow, 0.5
  event_i "i", 10, 1.55, 0.38, amp * 0.85, iow * 0.99, 0.5
  event_i "i", 10, 2.2, 0.38, amp * 0.8, iow * 0.99, 0.5
  elseif i(gwho) == 1 then
  event_i "i", 11, 0, i(glng) + 1.5, amp, icps, 0.5, 0
  else
  event_i "i", 11, 0, i(glng) + 1.5, amp, icps, 0.5, 0
  endif
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  who:k = Control("who", 3)
  gwho = int(who * 2 + 0.5)
  breath:k = Control("breath", 4)
  gbreath = breath
  dark:k = Control("dark", 5)
  gdark = dark
  top:k = Control("top", 6)
  gtop = 3 + top * 11
  lng:k = Control("lng", 7)
  glng = 0.5 * 12^lng
  wav:k = Control("wav", 8)
  gwav = wav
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
