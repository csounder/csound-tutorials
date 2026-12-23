<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
// procedural-1-modern.csd: A key is a seed
// Step 1 of 3: Build a sound effect generator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
// the first values of the controls, and their cc numbers
chnset 0.7, "volume"
chnset 1, "cc_volume"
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
chnset 1, "learn"                     // 1 = not learning

gaL@global:a init 0                   // every note adds its sound to these two
gaR@global:a init 0
gkcc@global:k init 0                  // the last controller that came in
gccval@global:k init 0
gnewcc@global:k init 0
massign 0, 1                          // all MIDI channels play instr 1
volume:i = chnget:i("volume")
gvolume@global:k init volume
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

instr 1                               // one note of the keyboard
  icps:i = cpsmidi()
  amp:i = ampmidi(0.7)
  bend:k = pchbend:k()                // from -1 to 1
  kcps:k = icps * semitone(bend * 2)  // two semitones up or down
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
  ifr:i = 80 * powoftwo(id1 * 5.5) * semitone(i(ghigh))
  end:i = ifr * powoftwo((id2 - 0.5) * 6)
  len:i = (0.06 + id3 * id3 * 0.9) * i(glong)
  aout:a = Anything(ifr, end, len, int(id4 * 3.99), id5 * id5 * 0.8 * i(gwild), 3 + id6 * 35, (id7 > 0.6 ? id7 - 0.3 : 0), (id8 > 0.65 ? 1.5 : 1), 0.3)
  xtratim len + 0.1
  gaL = gaL + aout * 0.6 * amp
  gaR = gaR + aout * 0.6 * amp
endin

instr 90                              // reads the MIDI controllers
  status:k, chan:k, data1:k, data2:k midiin
  gnewcc = (status == 176 ? 1 : 0)
  gkcc = data1
  gccval = data2
  volume:k = Control("volume", 2)
  gvolume = volume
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
