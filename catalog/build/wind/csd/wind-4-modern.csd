<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// wind-4-modern.csd: Around you
// Step 4 of 4: Build the wind. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0.5, "force"
chnset 21, "cc_force"
chnset 0.6, "gust"
chnset 22, "cc_gust"
chnset 0.436, "grate"
chnset 23, "cc_grate"
chnset 0.6, "house"
chnset 24, "cc_house"
chnset 0.2, "wire"
chnset 25, "cc_wire"
chnset 0.3, "leaf"
chnset 26, "cc_leaf"
chnset 0, "door"
chnset 27, "cc_door"
chnset 0.664, "att"
chnset 28, "cc_att"
chnset 0.735, "rel"
chnset 14, "cc_rel"
chnset 0.15, "dist"
chnset 15, "cc_dist"
chnset 0.2, "room"
chnset 16, "cc_room"
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
force:i = chnget:i("force")
gforce@global:k init force
gust:i = chnget:i("gust")
ggust@global:k init gust
grate:i = chnget:i("grate")
ggrate@global:k init 0.05 * 40^grate
house:i = chnget:i("house")
ghouse@global:k init house
wire:i = chnget:i("wire")
gwire@global:k init wire
leaf:i = chnget:i("leaf")
gleaf@global:k init leaf
door:i = chnget:i("door")
gdoor@global:k init door
att:i = chnget:i("att")
gatt@global:k init 0.05 * 120^att
rel:i = chnget:i("rel")
grel@global:k init 0.1 * 80^rel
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

// a corner, a wire or a keyhole: the wind whistles around it
opcode Whistle(anoi:a, kwind:k, kfrq:k, kq:k):a
  kf:k = kfrq * (0.75 + 0.45 * kwind)  // faster air, higher tone
  a1:a = reson(anoi, kf, kf / kq, 2)
  aout:a = a1 * kwind * kwind          // it needs speed to speak
  xout aout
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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.5)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
  slow:k = jspline:k(1, ggrate * 0.5, ggrate * 1.5)
  fast:k = jspline:k(0.35, ggrate * 3, ggrate * 7)
  wind:k = limit:k(gforce * (1 + (slow + fast) * ggust), 0, 1.6) // how hard it blows now
  rel:k = kcps / 261.626              // middle c is the normal size
  noi:a = pinker()
  noi = noi * 1.7
  body:a = butterbp(noi, 250 + 900 * wind, 300 + 500 * wind)
  ah1:a = Whistle(noi, wind, 410 * rel, 14)
  ah2:a = Whistle(noi, wind * 0.93, 640 * rel, 18)
  aw1:a = Whistle(noi, wind, 1700 * rel, 55)
  aw2:a = Whistle(noi, wind * 0.97, 2230 * rel, 60)
  aup:a = rand:a(1, 2)
  acr:a = dust2:a(1, 60 + 900 * wind)
  leaf:a = butterhp(aup * 0.35 * wind + acr, 2500)
  leaf = butterlp(leaf, 9000)
  shiv:k = jspline:k(0.4, 4, 14)
  door:a = Whistle(noi, wind + 0.2, 180 * rel, 9)
  door = door * (1 + shiv)
  aout:a = body * wind * 2.2 + (ah1 + ah2 * 0.7) * ghouse * 1.3 + (aw1 + aw2 * 0.7) * gwire * 1.3 + leaf * wind * (1 + shiv) * gleaf * 0.8 + door * gdoor * 2
  env:a = linsegr:a(0, i(gatt), 1, 1, 1, i(grel), 0)
  aL:a = aout * env
  aR:a = vdelay3(aL, a(60 + 40 * slow), 200)
  aR = aR * (1 - gdist * 0.2)
  gaL = gaL + aL * amp
  gaR = gaR + aR * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  force:k = Control("force", 3)
  gforce = force
  gust:k = Control("gust", 4)
  ggust = gust
  grate:k = Control("grate", 5)
  ggrate = 0.05 * 40^grate
  house:k = Control("house", 6)
  ghouse = house
  wire:k = Control("wire", 7)
  gwire = wire
  leaf:k = Control("leaf", 8)
  gleaf = leaf
  door:k = Control("door", 9)
  gdoor = door
  att:k = Control("att", 10)
  gatt = 0.05 * 120^att
  rel:k = Control("rel", 11)
  grel = 0.1 * 80^rel
  dist:k = Control("dist", 12)
  gdist = dist
  room:k = Control("room", 13)
  groom = room
endin

instr 95                              // the output for all notes together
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
