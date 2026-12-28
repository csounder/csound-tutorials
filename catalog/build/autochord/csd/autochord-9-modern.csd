<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// autochord-9-modern.csd: Four players on a stage
// Step 9 of 9: Build an AutoChord. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "home"
chnset 21, "cc_home"
chnset 0, "mode"
chnset 22, "cc_mode"
chnset 0.333, "drop"
chnset 24, "cc_drop"
chnset 0.7, "bass"
chnset 25, "cc_bass"
chnset 0, "stay"
chnset 26, "cc_stay"
chnset 0.5, "color"
chnset 27, "cc_color"
chnset 0, "hand"
chnset 28, "cc_hand"
chnset 0, "far"
chnset 14, "cc_far"
chnset 0, "inst"
chnset 15, "cc_inst"
chnset 0.167, "strum"
chnset 16, "cc_strum"
chnset 1, "learn"                                         // 1 = not learning

gaL@global:a init 0                                       // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                                      // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                                              // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
home:i = chnget:i("home")
ghome@global:k init int(home * 11 + 0.5)
imode:i = chnget:i("mode")
gkmode@global:k init int(imode * 7 + 0.5)
drop:i = chnget:i("drop")
gdrop@global:k init int(drop * 3 + 0.5)
bass:i = chnget:i("bass")
gbass@global:k init bass
stay:i = chnget:i("stay")
gstay@global:k init int(stay * 1 + 0.5)
color:i = chnget:i("color")
gcolor@global:k init int(color * 4 + 0.5)
hand:i = chnget:i("hand")
ghand@global:k init int(hand * 1 + 0.5)
far:i = chnget:i("far")
gfar@global:k init 7 + far * 5
inst:i = chnget:i("inst")
ginst@global:k init int(inst * 3 + 0.5)
strum:i = chnget:i("strum")
gstrum@global:k init strum * 90

// the function tables
gimode@global:i = ftgen(20, 0, 64, -2,
  0, 2, 4, 5, 7, 9, 11, 0, 0, 2, 3, 5, 7, 8, 10, 0,
  0, 2, 3, 5, 7, 9, 10, 0, 0, 1, 3, 5, 7, 8, 10, 0,
  0, 2, 4, 6, 7, 9, 11, 0, 0, 2, 4, 5, 7, 9, 10, 0,
  0, 2, 3, 5, 7, 8, 11, 0, 0, 2, 3, 5, 7, 9, 11, 0) // eight modes, in half steps
groot1@global:i = 4                                       // the root of the last chord
gset@global:i = ftgen(21, 0, 32, -2,
  1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0,
  0, 1, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0) // triad, seventh, ninth: which steps above the root
giv1@global:i = 30                                        // where the three voices were last time
giv2@global:i = 32
giv3@global:i = 34
glad@global:i = ftgen(22, 0, 16, -2, 0, 7, 2, 9, 4, 11, 6, 8, 3, 10, 5, 1) // from inside to outside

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

// from a key of the piano to a step of our key. a stranger becomes the step below
opcode ToStep(inote:i):i
  rel:i = inote - i(ghome)
  oct:i = int(rel / 12)
  ipc:i = rel % 12
  step:i = 0
  ix:i = 1
  while ix < 7 do
  itone:i = table:i(i(gkmode) * 8 + ix, 20)
  step = (itone <= ipc ? ix : step)
  ix = ix + 1
  od
  iout:i = oct * 7 + step
  xout iout
endop

// and back: from a step to a key of the piano
opcode ToKey(istep:i):i
  oct:i = int(istep / 7)
  itone:i = table:i(i(gkmode) * 8 + istep % 7, 20)
  key:i = i(ghome) + oct * 12 + itone
  xout key
endop

// one voice: a small electric piano
opcode Tine(inote:i, kb:k):a
  kf:k = cpsmidinn(inote) * semitone(kb * 2)
  kx:k = expseg:k(1, 0.25, 0.3, 2, 0.12, 1, 0.12)
  mod:a = poscil:a(kf * kx * 0.9, kf)
  a1:a = poscil:a(0.8, kf + mod)
  a2:a = poscil:a(kx * 0.12, kf * 4)
  aout:a = a1 + a2
  xout aout
endop

// which chord? three candidates: your note is the root, the third or the fifth
opcode Choose(istep:i):i
  best:i = -100
  root:i = istep
  ix:i = 0
  while ix < 3 do
  cand:i = istep - ix * 2
  move:i = (cand - groot1 + 700) % 7                      // how many steps up from the last root
  fit:i = (ix == 1 ? 1.6 : (ix == 2 ? 1.2 : 1))           // a third is worth the most
  ik1:i = ToKey(cand)
  ik5:i = ToKey(cand + 4)
  fit = (ik5 - ik1 == 6 ? fit - 1.5 : fit)                // a diminished chord only if nothing else will do
  good:i = (move == 3 ? 2 : (move == 1 || move == 5 ? 1.3 : (move == 0 ? -0.5 : 0.4))) // a fourth up is the strongest step
  root = (fit + good > best ? cand : root)
  best = (fit + good > best ? fit + good : best)
  ix = ix + 1
  od
  groot1@global:i = root
  xout root
endop

// the next tone of the chord below a step
opcode Under(ifrom:i, iroot:i, iset:i):i
  step:i = ifrom
  found:i = 0
  while found == 0 do
  step = step - 1
  found = table:i(iset * 8 + (step - iroot + 700) % 7, 21)
  od
  xout step
endop

// does your note fit into the last chord?
opcode Fits(istep:i):i
  iup:i = (istep - groot1 + 700) % 7
  yes:i = (iup == 0 || iup == 2 || iup == 4 || iup == 6 ? 1 : 0)
  xout yes
endop

// the shortest way to a tone of the chord that nobody else has
opcode Near(iold:i, iroot:i, iset:i, ino1:i, ino2:i):i
  ix:i = 0
  new:i = iold
  found:i = 0
  while found == 0 do
  ix = ix + 1  // 0, 1 up, 1 down, 2 up, 2 down ...
  new = iold + int(ix / 2) * (ix % 2 == 0 ? 1 : -1)
  found = table:i(iset * 8 + (new - iroot + 700) % 7, 21)
  found = (new == ino1 || new == ino2 ? 0 : found)
  od
  xout new
endop

// the home of the parent scale: lydian, after george russell
opcode Parent(iroot:i):i
  ik:i = ToKey(iroot)
  i3:i = ToKey(iroot + 2)
  i5:i = ToKey(iroot + 4)
  i7:i = ToKey(iroot + 6)
  iup:i = (i3 - ik == 3 ? 3 : (i7 - ik == 10 ? 10 : 0))  // minor: a third up. dominant: a step down
  iup = (i5 - ik == 6 ? 6 : iup)                         // half diminished: its flat fifth
  home:i = (ik + iup) % 12
  xout home
endop

// the next key below your note that has this name
opcode Below(inote:i, ipc:i):i
  down:i = (inote - ipc + 120) % 12
  low:i = inote - (down == 0 ? 12 : down)
  xout low
endop

// four players: 0 electric piano, 1 strings, 2 choir
opcode Player(iinst:i, inote:i, kb:k):a
  if iinst == 0 then
  aout:a = Tine(inote, kb)
  elseif iinst == 1 then
  kin:k = linseg:k(0, 0.3, 0, 0.5, 1, 1, 1)
  kv:k = poscil:k(kin * 0.004, 5.1 + inote * 0.01)
  kf:k = cpsmidinn(inote) * semitone(kb * 2) * (1 + kv)
  a1:a = vco2(0.34, kf)
  a2:a = vco2(0.34, kf * 1.003)
  aout = butterlp(a1 + a2, 700 + cpsmidinn(inote) * 3)
  else
  kin = linseg:k(0, 0.2, 0, 0.6, 1, 1, 1)
  kv = poscil:k(kin * 0.006, 5.4 - inote * 0.008)
  kf = cpsmidinn(inote) * semitone(kb * 2) * (1 + kv)
  src:a = vco2(0.5, kf)
  aw1:a = butterbp(src, 640, 110)
  aw2:a = butterbp(src, 1080, 120)
  aw3:a = butterbp(src, 2650, 200)
  aout = src * 0.05 + aw1 * 3 + aw2 * 2.2 + aw3 * 1.2
  endif
  xout aout
endop

// each player has a place on the stage, and a moment to come in
opcode Stage(ain:a, ipan:i, ilate:i):(a,a)
  del:a = delay(ain, ilate + 0.001)
  aL:a = del * sqrt(1 - ipan)
  aR:a = del * sqrt(ipan)
  xout aL, aR
endop

instr 1                                                   // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.3)
  bend:k = pchbend:k()                                    // from -1 to 1
  kcps:k = icps * semitone(bend * 2)                      // two semitones up or down
  note:i = int(12 * (octcps(icps) - 8) + 60.5)
  step:i = ToStep(note)
  if i(ghand) == 1 then                                   // you play the bass
  root:i = step
  groot1 = root
  set:i = (i(gcolor) < 3 ? i(gcolor) : 1)
  is1:i = Near(giv1, root, set, 0, 0)
  is2:i = Near(giv2, root, set, is1, 0)
  is3:i = Near(giv3, root, set, is1, is2)
  giv1 = (is1 < 26 ? is1 + 7 : (is1 > 38 ? is1 - 7 : is1)) // not too low, not too high
  giv2 = (is2 < 26 ? is2 + 7 : (is2 > 38 ? is2 - 7 : is2))
  giv3 = (is3 < 26 ? is3 + 7 : (is3 > 38 ? is3 - 7 : is3))
  else                                                    // you play the melody
  fits:i = Fits(step)
  if i(gstay) == 1 && fits == 1 then
  root = groot1                                           // no need for a new one
  else
  root = Choose(step)
  endif
  col:i = i(gcolor)
  if col < 3 then
  is1 = Under(step, root, col)
  is2 = Under(is1, root, col)
  is3 = Under(is2, root, col)
  else
  gap:i = (col == 3 ? 3 : 1)
  is1 = step - gap
  is2 = step - gap * 2
  is3 = step - gap * 3
  endif
  drop:i = (col < 3 ? i(gdrop) : 0)
  is1 = (drop == 1 || drop == 3 ? is1 - 7 : is1)          // seven steps are one octave
  is2 = (drop == 2 ? is2 - 7 : is2)
  is3 = (drop == 3 ? is3 - 7 : is3)
  endif
  i1:i = ToKey(is1)
  i2:i = ToKey(is2)
  i3:i = ToKey(is3)
  if i(gfar) >= 7.5 && i(ghand) == 0 then                 // outward
  par:i = Parent(root)
  far:i = int(i(gfar) + 0.5)
  it1:i = table:i(far - 1, 22)                            // the outermost tone, and its neighbor
  it2:i = table:i(far - 2, 22)
  third:i = ToKey(root + 2)
  i1 = Below(note, (par + it1) % 12)
  i2 = Below(note, (par + it2) % 12)
  i3 = Below(note - 7, third % 12)
  endif
  ib:i = ToKey(root % 7 + 14)
  iq:i = i(ginst)
  iq0:i = (iq == 3 ? 0 : iq)                              // four soloists: every voice is somebody else
  iq1:i = (iq == 3 ? 2 : iq)
  iq2:i = (iq == 3 ? 1 : iq)
  iq3:i = (iq == 3 ? 1 : iq)
  a0:a = Player(iq0, note, bend)
  a1:a = Player(iq1, i1, bend)
  a2:a = Player(iq2, i2, bend)
  a3:a = Player(iq3, i3, bend)
  ab:a = Tine(ib, bend)
  ist:i = i(gstrum) * 0.001
  aL1:a, aR1:a Stage a1, 0.2, ist * 2                     // from the lowest to the highest
  aL2:a, aR2:a Stage a2, 0.8, ist
  aL3:a, aR3:a Stage a3, 0.35, 0
  bass:i = i(gbass) * (1 - i(ghand))
  env:a = madsr:a((iq == 0 ? 0.004 : 0.07), 1.6, (iq == 0 ? 0.5 : 0.85), 0.3)
  gaL = gaL + (a0 * 0.75 + (aL1 + aL2 + aL3) * 0.85 + ab * bass * 0.75) * env * amp * 0.34
  gaR = gaR + (a0 * 0.75 + (aR1 + aR2 + aR3) * 0.85 + ab * bass * 0.75) * env * amp * 0.34
endin

instr 90                                                  // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  home:k = Control("home", 3)
  ghome = int(home * 11 + 0.5)
  kmode:k = Control("mode", 4)
  gkmode = int(kmode * 7 + 0.5)
  drop:k = Control("drop", 6)
  gdrop = int(drop * 3 + 0.5)
  bass:k = Control("bass", 7)
  gbass = bass
  stay:k = Control("stay", 8)
  gstay = int(stay * 1 + 0.5)
  color:k = Control("color", 9)
  gcolor = int(color * 4 + 0.5)
  hand:k = Control("hand", 10)
  ghand = int(hand * 1 + 0.5)
  far:k = Control("far", 11)
  gfar = 7 + far * 5
  inst:k = Control("inst", 12)
  ginst = int(inst * 3 + 0.5)
  strum:k = Control("strum", 13)
  gstrum = strum * 90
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
