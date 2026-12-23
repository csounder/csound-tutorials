<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// groovebox-2-modern.csd: The bass
// Step 2 of 5: Build a groove box. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 1, "run"
chnset 21, "cc_run"
chnset 0.467, "bpm"
chnset 22, "cc_bpm"
chnset 0.4, "beat"
chnset 23, "cc_beat"
chnset 0.15, "swing"
chnset 24, "cc_swing"
chnset 0.3, "human"
chnset 25, "cc_human"
chnset 0.8, "dlev"
chnset 26, "cc_dlev"
chnset 0.7, "blev"
chnset 27, "cc_blev"
chnset 0.5, "line"
chnset 14, "cc_line"
chnset 0.373, "bcut"
chnset 15, "cc_bcut"
chnset 0.65, "bres"
chnset 16, "cc_bres"
chnset 0.5, "benv"
chnset 17, "cc_benv"
chnset 0.3, "bslide"
chnset 18, "cc_bslide"
chnset 0, "drop"
chnset 75, "cc_drop"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
irun:i = chnget:i("run")
grun@global:k init int(irun * 1 + 0.5)
bpm:i = chnget:i("bpm")
gbpm@global:k init 50 + bpm * 150
beat:i = chnget:i("beat")
gbeat@global:k init int(beat * 5 + 0.5)
swing:i = chnget:i("swing")
gswing@global:k init swing
human:i = chnget:i("human")
ghuman@global:k init human
dlev:i = chnget:i("dlev")
gdlev@global:k init dlev
blev:i = chnget:i("blev")
gblev@global:k init blev
iline:i = chnget:i("line")
gline@global:k init int(iline * 4 + 0.5)
bcut:i = chnget:i("bcut")
gbcut@global:k init 80 * 75^bcut
bres:i = chnget:i("bres")
gbres@global:k init bres
benv:i = chnget:i("benv")
gbenv@global:k init benv * 6
bslide:i = chnget:i("bslide")
gbslide@global:k init bslide
drop:i = chnget:i("drop")
gdrop@global:k init int(drop * 1 + 0.5)

// the function tables
gaDL@global:a init 0                                      // the drums
gaDR@global:a init 0
gkey@global:k init 0                                      // the key: 0 is c
// six beats. in each table: 16 steps for one beat, then 16 for the next
gkik@global:i = ftgen(21, 0, 128, -2,
  1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0,
  1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0,
  1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0,
  1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0,
  1, 0, 0, 0.6, 1, 0, 0, 0.6, 1, 0, 0, 0.6, 1, 0, 0, 0.6,
  1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0) // kick
gsna@global:i = ftgen(22, 0, 128, -2,
  0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0,
  0, 0.3, 0, 0, 1, 0, 0, 0.3, 0, 0.3, 0, 0, 1, 0, 0, 0.3,
  0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0,
  0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0.3,
  1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0,
  0, 0, 0, 0, 1, 0, 0, 0.3, 0, 0.3, 0, 0, 1, 0, 0, 0.3) // snare
ghat@global:i = ftgen(23, 0, 128, -2,
  1, 0, 0.6, 0, 1, 0, 0.6, 0, 1, 0, 0.6, 0, 1, 0, 0.6, 0,
  1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6, 1, 0.6,
  0, 0.3, 1, 0.3, 0, 0.3, 1, 0.3, 0, 0.3, 1, 0.3, 0, 0.3, 1, 0.3,
  1, 0, 0.6, 0, 1, 0, 0.6, 0.6, 1, 0, 0.6, 0, 1, 0, 0.6, 0.3,
  1, 0.3, 0.6, 0.3, 1, 0.3, 0.6, 0.3, 1, 0.3, 0.6, 0.3, 1, 0.3, 0.6, 0.3,
  1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0) // closed hat
gopn@global:i = ftgen(24, 0, 128, -2,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0,
  0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0) // open hat
// five bass lines in semitones. 99 is a rest, and 50 or more above a note means a slide
glin@global:i = ftgen(31, 0, 128, -2,
  0, 99, 99, 99, 0, 99, 99, 99, 0, 99, 99, 99, 0, 99, 99, 99,
  0, 99, 12, 99, 0, 99, 12, 99, 0, 99, 12, 99, 0, 12, 0, 12,
  0, 0, 12, 0, 53, 0, 99, 0, 60, 0, 3, 99, 0, 65, 10, 12,
  0, 99, 99, 0, 3, 99, 5, 99, 7, 99, 99, 7, 5, 99, 3, 99,
  0, 99, 99, 99, 99, 99, 0, 99, 99, 99, 7, 99, 5, 99, 3, 99)
gaB@global:a init 0
gbfrq@global:k init 65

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
  p3 = 0.3 * 3
  fall:k = expon:k(1, 0.045, 0.01)
  frq:k = 48 * (1 + 4 * fall)
  amp:a = expon:a(1, 0.3, 0.05)
  skin:a = poscil:a(amp, frq)
  click:a = expon:a(1, 0.004, 0.001)
  anoise:a = rand:a(click, 2)
  aout:a = tanh((skin + anoise * 0.4 * 0.5) * 1.6) * p4 * 0.8
  end:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  gaDL = gaDL + aout * end
  gaDR = gaDR + aout * end
endin

// snare: two modes of the skin, and the noise of the wires
instr 12
  p3 = 0.17 * 3
  env:a = expon:a(1, 0.17, 0.05)
  body:a = expon:a(1, 0.06, 0.05)
  a1:a = poscil:a(body, 185)
  a2:a = poscil:a(body * 0.6, 185 * 1.78)
  anoise:a = rand:a(1, 2)
  anoise = butterhp(anoise, 1400)
  anoise = butterlp(anoise, 9000)
  aout:a = ((a1 + a2) * (1 - 0.65 * 0.6) + anoise * env * 0.65 * 1.1) * p4 * 0.55
  end:a = linseg:a(1, p3 - 0.02, 1, 0.02, 0)
  gaDL = gaDL + aout * end
  gaDR = gaDR + aout * end
endin

// hats: six square waves that do not fit together. p5 is the length
instr 13
  dec:i = 0.045 * p5
  p3 = dec * 3
  if p5 < 2 then                                          // a closed hat stops the open one
  turnoff2_i 13.2, 4, 0
  endif
  a1:a = vco2(0.2, 205.3, 10)
  a2:a = vco2(0.2, 304.4, 10)
  a3:a = vco2(0.2, 369.6, 10)
  a4:a = vco2(0.2, 522.7, 10)
  a5:a = vco2(0.2, 540, 10)
  a6:a = vco2(0.2, 800, 10)
  anoise:a = rand:a(0.3, 2)
  asum:a = a1 + a2 + a3 + a4 + a5 + a6 + anoise
  asum = butterhp(asum, 7500)
  asum = butterhp(asum, 7500)
  env:a = expon:a(1, dec, 0.05)
  end:a = linseg:a(1, p3 - 0.01, 1, 0.01, 0)
  aout:a = asum * env * end * p4 * 0.9
  gaDL = gaDL + aout * 0.8
  gaDR = gaDR + aout
endin

// the bass: one sawtooth, one filter, one note at a time
instr 20
  ifrq:i = cpsmidinn(p4)
  kfrq:k = linseg:k(i(gbfrq), 0.001 + 0.06 * p5, ifrq, 1, ifrq) // the slide comes from the last note
  gbfrq init ifrq
  osc:a = vco2(1, kfrq)
  kenv:k = expon:k(1, 0.22, 0.02)
  kcf:k = limit:k(gbcut * powoftwo(kenv * gbenv), 50, 14000)
  flt:a = diode_ladder(osc, kcf, gbres * 15, 1, 1.5)
  aenv:a = linseg:a(0, 0.003, 1, p3 - 0.013, 0.8, 0.01, 0)
  gaB = gaB + flt * aenv * 0.7
endin

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(1)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  gkey init int(12 * (octcps(icps) - 8) + 0.5) % 12       // a key changes the key
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  krun:k = Control("run", 3)
  grun = int(krun * 1 + 0.5)
  bpm:k = Control("bpm", 4)
  gbpm = 50 + bpm * 150
  beat:k = Control("beat", 5)
  gbeat = int(beat * 5 + 0.5)
  swing:k = Control("swing", 6)
  gswing = swing
  human:k = Control("human", 7)
  ghuman = human
  dlev:k = Control("dlev", 8)
  gdlev = dlev
  blev:k = Control("blev", 9)
  gblev = blev
  kline:k = Control("line", 11)
  gline = int(kline * 4 + 0.5)
  bcut:k = Control("bcut", 12)
  gbcut = 80 * 75^bcut
  bres:k = Control("bres", 13)
  gbres = bres
  benv:k = Control("benv", 14)
  gbenv = benv * 6
  bslide:k = Control("bslide", 15)
  gbslide = bslide
  drop:k = Control("drop", 22)
  gdrop = int(drop * 1 + 0.5)
endin

instr 95                                                  // the output for all notes together
  pos:k init 0                                            // the place in the bar, from 0 to 1
  old:k init -1
  bar:k init 0
  if grun == 1 then
  step:k = int(pos * 16)
  if step != old then                                     // a new sixteenth note
  kat:k = gbeat * 16 + step
  kk:k = table:k(kat, 21)
  ks:k = table:k(kat, 22)
  kh:k = table:k(kat, 23)
  ko:k = table:k(kat, 24)
  dur:k = 15 / gbpm
  kr1:k = random:k(0, ghuman * 0.012)
  kr2:k = random:k(1 - ghuman * 0.5, 1)
  late:k = (step % 2 == 1 ? gswing * dur * 0.5 : 0) + kr1
  kon:k = (gdrop == 1 ? 0 : 1)
  if kk * kon > 0 then
  event "i", 11, late, 1, kk
  endif
  if ks * kon > 0 then
  event "i", 12, late, 1, ks * kr2
  endif
  if kh > 0 then
  event "i", 13.1, late, 1, kh * 0.55 * kr2, 1
  endif
  if ko * kon > 0 then
  event "i", 13.2, late, 1, ko * 0.55, 7
  endif
  kline:k = table:k(gline * 16 + step, 31)
  if kline < 99 then
  slide:k = (kline >= 50 ? 1 : 0)
  note:k = 36 + gkey + 0 + (slide == 1 ? kline - 50 : kline)
  event "i", 20, late, dur * (slide == 1 ? 1.05 : 0.8), note, (slide == 1 ? 1 : gbslide * 0.4)
  endif
  endif
  old = step
  pos = pos + gbpm / 240 / kr
  if pos >= 1 then
  pos = pos - 1
  bar = bar + 1
  endif
  else
  pos = 0
  old = -1
  endif
  aL:a = (gaDL * gdlev + gaB * gblev * 2.2) * gvolume * gvolume * 2
  aR:a = (gaDR * gdlev + gaB * gblev * 2.2) * gvolume * gvolume * 2
  gaDL = 0
  gaDR = 0
  gaB = 0
  outs tanh(aL), tanh(aR)
endin

</CsInstruments>
<CsScore>
// THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
