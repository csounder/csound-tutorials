<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// procedural-2-modern.csd: Categories
// Step 2 of 3: Build a sound effect generator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
chnset 0, "cat"
chnset 21, "cc_cat"
chnset 0.008, "seed"
chnset 22, "cc_seed"
chnset 0.4, "wild"
chnset 23, "cc_wild"
chnset 0.5, "long"
chnset 24, "cc_long"
chnset 0.5, "high"
chnset 25, "cc_high"
chnset 0, "again"
chnset 27, "cc_again"
chnset 1, "learn"                   // 1 = not learning

gaL@global:a init 0                 // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                        // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
cat:i = chnget:i("cat")
gcat@global:k init int(cat * 8 + 0.5)
iseed:i = chnget:i("seed")
gseed@global:k init iseed * 127
wild:i = chnget:i("wild")
gwild@global:k init wild
long:i = chnget:i("long")
glong@global:k init 0.2 * 25^long
high:i = chnget:i("high")
ghigh@global:k init -24 + high * 48
again:i = chnget:i("again")
gagain@global:k init again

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

// a number between 0 and 1 that depends only on the seed and on its place in the list
opcode Dice(iseed:i, iwhich:i):i
  ix:i = frac(sin(iseed * 12.9898 + iwhich * 78.233) * 43758.5453)
  ix = abs(ix)
  xout ix
endop

// the synthesizer that can do everything
opcode Anything(ifr:i, iend:i, ilen:i, iwav:i, ivib:i, ivra:i, inoi:i, ijmp:i, isus:i):a
  kfr:k = expseg:k(ifr, ilen, iend, 1, iend)
  kvb:k = poscil:k(ivib, ivra)
  kjp:k = linseg:k(1, ilen * 0.33, 1, 0.001, ijmp, ilen, ijmp) // a jump after one third
  kfr = limit:k(kfr * (1 + kvb) * kjp, 20, 14000)
  if iwav == 0 then
  osc:a = vco2(1, kfr, 10)
  elseif iwav == 1 then
  osc = vco2(1, kfr)
  elseif iwav == 2 then
  osc = poscil:a(1, kfr)
  else
  osc = vco2(1, kfr, 2, 0.2)
  endif
  noi:a = randh:a(1, limit(kfr * 12, 200, 22000), 2)
  env:a = linseg:a(0, 0.002, 1, ilen * isus, 0.8, ilen * (1 - isus), 0, 1, 0)
  aout:a = (osc * (1 - inoi) + noi * inoi * 1.2) * env
  xout aout
endop

instr 1                             // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()              // from -1 to 1
  kcps:k = icps * semitone(bend * 2) // two semitones up or down
  note:i = int(12 * (octcps(icps) - 8) + 60.5)
  chg:i = random:i(0, 1000)
  iseed:i = note + int(i(gseed)) * 128 + int(chg * i(gagain))
  id1:i = Dice(iseed, 1)
  id2:i = Dice(iseed, 2)
  id3:i = Dice(iseed, 3)
  id4:i = Dice(iseed, 4)
  id5:i = Dice(iseed, 5)
  id6:i = Dice(iseed, 6)
  id7:i = Dice(iseed, 7)
  id8:i = Dice(iseed, 8)
  cat:i = i(gcat)
  iw:i = i(gwild)
  ifr:i = 80 * powoftwo(id1 * 5.5)  // anything
  end:i = ifr * powoftwo((id2 - 0.5) * 6)
  len:i = 0.06 + id3 * id3 * 0.9
  wav:i = int(id4 * 3.99)
  vib:i = id5 * id5 * 0.8 * iw
  vra:i = 3 + id6 * 35
  noi:i = (id7 > 0.6 ? id7 - 0.3 : 0)
  jmp:i = (id8 > 0.65 ? 1.5 : 1)
  sus:i = 0.3
  if cat == 1 then                  // coin: two notes, the second one higher
  ifr = 700 + id1 * 700
  end = ifr
  len = 0.25 + id3 * 0.25
  wav = (id4 < 0.6 ? 0 : 2)
  vib = 0
  noi = 0
  jmp = (id8 < 0.5 ? 1.335 : 1.498)
  elseif cat == 2 then              // laser: it falls
  ifr = 1200 + id1 * 3000
  end = ifr * (0.05 + id2 * 0.2)
  len = 0.12 + id3 * 0.25
  noi = id7 * 0.25 * iw
  jmp = 1
  elseif cat == 3 then              // jump: it rises
  ifr = 150 + id1 * 250
  end = ifr * (2 + id2 * 2.5)
  len = 0.12 + id3 * 0.2
  wav = 0
  vib = 0
  noi = 0
  jmp = 1
  elseif cat == 4 then              // hit: short noise that falls
  ifr = 300 + id1 * 500
  end = 40 + id2 * 60
  len = 0.06 + id3 * 0.14
  noi = 0.4 + id7 * 0.6
  jmp = 1
  sus = 0.05
  elseif cat == 5 then              // explosion
  ifr = 200 + id1 * 300
  end = 20 + id2 * 15
  len = 0.6 + id3 * 1.2
  noi = 0.9 + id7 * 0.1
  jmp = 1
  sus = 0.1
  elseif cat == 6 then              // power up: it climbs and trembles
  ifr = 200 + id1 * 300
  end = ifr * (3 + id2 * 3)
  len = 0.5 + id3 * 0.7
  vib = 0.15 + id5 * 0.3
  vra = 8 + id6 * 14
  noi = 0
  sus = 0.7
  elseif cat == 8 then              // creature: a small throat
  ifr = 200 + id1 * 900
  end = ifr * (0.5 + id2 * 1.4)
  len = 0.15 + id3 * 0.5
  wav = 1
  vib = 0.05 + id5 * 0.25
  vra = 18 + id6 * 40
  noi = id7 * 0.2
  jmp = 0.7 + id8 * 0.7
  sus = 0.4
  endif
  len = len * i(glong)
  ifr = ifr * semitone(i(ghigh))
  end = end * semitone(i(ghigh))
  aout:a = Anything(ifr, end, len, wav, vib, vra, noi, jmp, sus)
  xtratim len + 0.1
  gaL = gaL + aout * 0.6 * amp
  gaR = gaR + aout * 0.6 * amp
endin

instr 90                            // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
  cat:k = Control("cat", 3)
  gcat = int(cat * 8 + 0.5)
  kseed:k = Control("seed", 4)
  gseed = kseed * 127
  wild:k = Control("wild", 5)
  gwild = wild
  long:k = Control("long", 6)
  glong = 0.2 * 25^long
  high:k = Control("high", 7)
  ghigh = -24 + high * 48
  again:k = Control("again", 9)
  gagain = again
endin

instr 95                            // the output for all notes together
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
