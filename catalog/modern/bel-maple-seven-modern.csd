<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-maple-seven-modern.csd: Maple Seven
// Brian Baughn. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

grvb@global:a init 0
gdelay@global:a init 0
gdelay2@global:a init 0
gmousy@global:a init 0
gmousy2@global:a init 0
gmousy3@global:a init 0
gmousy4@global:a init 0
glfo@global:k init 0

// drums
instr 101
  level:i = 1
  drum:i = p6
  rvbsend:i = 0
  delsend:i = 0.2
  if (drum == 1) kgoto kick
  if (drum == 2) kgoto snare
  if (drum == 3) kgoto hihat

kick:
  penv:k = linseg:k(60, 1, 40)
  ampenv:k = expseg:k(0.001, 0.01, p4, 1, 0.001)
  a1:a = foscil(ampenv, penv, 1, 4, p5, 1)
  kgoto contin

snare:
  ampenv = expseg:k(p4, 0.5, 0.001)
  a1 = oscil:a(ampenv, p5, 2)
  kgoto contin

hihat:
  ampenv = linseg:k(p4 + 5000, 0.2, 0)
  sig:a = oscil:a(ampenv, p5, 2)
  filt2:a = atone(sig, 8000)
  filt1:a = atone(filt2, 8000)
  a1 = filt2
  kgoto contin

contin:
  a1 = a1 * level
  outs a1 / 32768, a1 / 32768
  grvb = grvb + a1 * rvbsend
  gdelay = gdelay + a1 * delsend
endin

// sine
instr 102
  level:i = 0.8
  stay:i = 0.2
  fall:i = 1
  frq:i = cpspch(p5)
  ipan:i = (p6 / 128)
  rvbsend:i = 0.1
  delsend:i = 0.5

  if (p7 == 0) kgoto contin
  vib:k = oscil:k(100, 8, 1)                    // if anything other than 0 is in p7, vibrato

contin:
  ampenv:k = linseg:k(0, 0.01, p4, 0.05, (p4 / 2), 1, 0)
  penv:k = linseg:k(frq, fall, cpspch((p5 - 0.01)))
  sound:a = oscil:a(ampenv, penv + vib, 1)
  a1:a = 2 * sound * ipan
  a2:a = 2 * sound * (1 - ipan)
  a1 = a1 * level
  a2 = a2 * level
  outs a2 / 32768, a1 / 32768
  grvb = grvb + sound * rvbsend
  gdelay = gdelay + sound * delsend
  ampenv = 0
endin

// guitar
instr 103
  level:i = 0.8
  amp:i = p4 * 0.7
  whoneedsthis:i = p6
  dur:i = p3
  frq:i = cpspch(p5)
  delsend:i = 0.4
  rvbsend:i = 0
  ampenv:k = linseg:k(amp, dur, 0)
  a1:a = pluck(ampenv, frq, frq / 2, 0, 1)

  a1 = a1 * level
  // outs a1, a1
  grvb = grvb + a1 * rvbsend
  gdelay2 = gdelay2 + a1 * delsend
endin

// grain dive
instr 104
  level:i = 1
  frq:i = p5
  dur:i = p3
  amp:i = p4
  dens:i = 1100
  ampdeviation:i = 0
  pitchoff:i = 880
  graindur:i = 0.01

  delsend:i = 0.1
  rvbsend:i = 0.1

  ampenv:k = linseg:k(0, 0.01, p4, dur - 0.1, 0)
  trem:k = oscil:k(1, 5, 1)
  pitchoffc:k = linseg:k(frq * 2, dur, 0)

  sig:a = grain(ampenv * trem, pitchoffc, dens, ampdeviation, pitchoffc, graindur, 1, 1, 1)

  panenv:k = linseg:k(0.8, dur, 0.2)            // do some cool panning
  a1:a = sig * panenv
  a2:a = sig * (1 - panenv)
  a1 = a1 * level
  a2 = a2 * level
  outs a1 / 32768, a2 / 32768
  gdelay = gdelay + sig * delsend
  grvb = grvb + sig * rvbsend
endin

// bass
instr 105
  amp:i = p4
  dur:i = p3
  whoneedsthis:i = p6
  frq:i = cpspch(p5)
  filtenv:k = linseg:k(5000, dur, 60)
  ampenv:k = linseg:k(0, 0.01, amp, dur - 0.05, 0)
  sig:a = oscil:a(ampenv, frq, 3)               // triangle wave, biatch
  filt3:a = tone(sig, filtenv)
  filt2:a = tone(filt3, filtenv)
  filt1:a = reson(filt2, filtenv, 1000)
  filt:a = reson(filt1, 80, 300)
  fin:a = balance(filt, sig)

  outs fin / 32768, fin / 32768
endin

// sawtooth
instr 106
  dur:i = p3
  amp:i = p4 / 3
  delsend:i = 0.8
  rvbsend:i = 0
  frq:i = cpspch(p5)
  filtenv:k = linseg:k(1000, dur, 100)
  ampenv:k = linseg:k(0, 0.01, amp, dur - 0.01, 0)
  // asig oscil kampenv, ifrq, 4
  sig:a = pluck(ampenv, frq, frq, 4, 6)
  filt2:a = butterlp(sig, glfo * 8000 + filtenv)
  filt1:a = butterbp(sig, glfo * 8000 + filtenv, 100)
  fin:a = balance(filt1, sig)

  a1:a = filt2
  outs a1 / 32768, a1 / 32768
  gdelay = gdelay + a1 * delsend
  grvb = grvb + a1 * rvbsend
endin

// effects
// global lfo
instr 197
  glfo = expseg:k(0.001, 6, 1, 6, 0.001)
endin

// globle dillay 2   ; eigth notes
instr 196
  dellevel:i = 0.5
  deltime:i = 1 * (60 / 150)
  delstereospread:i = 0.3                       // (max = .5)
  gdelay2 = gdelay2 * dellevel
  sec:a = delay(gdelay2, deltime)               // setup the offset to go to asig2
  nit:a = delay(gdelay2 + gmousy3, deltime)     // calculate the first delay
  sig:a = delay(gdelay2 + gmousy4, (deltime * 2)) // start the chain for asig
  sig2:a = delay(sec + gmousy3, (deltime * 2))  // start the chain for asig2
  gmousy3 = sig * 0.5
  gmousy4 = sig2 * 0.5                          // multiplier for loop

  // a1 = asig * (.5 + idelstereospread) + ((asig2 + anit) * (.5 - idelstereospread))
  // a2 = (asig2 * (.5 + idelstereospread)) + (asig * (.5 - idelstereospread))
  outs sig / 32768, (sig2 + nit) / 32768
  gdelay2 = 0
endin

// globle dillay
instr 198
  dellevel:i = 0.5
  deltime:i = 1 * (60 / 200)
  delstereospread:i = 0.3                       // (max = .5)
  gdelay = gdelay * dellevel
  sec:a = delay(gdelay, deltime)                // setup the offset to go to asig2
  nit:a = delay(gdelay + gmousy, deltime)       // calculate the first delay
  sig:a = delay(gdelay + gmousy2, (deltime * 2)) // start the chain for asig
  sig2:a = delay(sec + gmousy, (deltime * 2))   // start the chain for asig2
  gmousy = sig * 0.5
  gmousy2 = sig2 * 0.5                          // multiplier for loop

  // a1 = asig * (.5 + idelstereospread) + ((asig2 + anit) * (.5 - idelstereospread))
  // a2 = (asig2 * (.5 + idelstereospread)) + (asig * (.5 - idelstereospread))
  outs sig / 32768, (sig2 + nit) / 32768
  gdelay = 0
endin

// globle revarb
instr 199
  rvbtim:i = 0.5
  hiatn:i = 0.5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb / 32768, rvb / 32768
  grvb = 0
endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  // sine
f 2 0 4096 21 6 1  // noise
f 3 0 4096 7 0 1024 1 2048 -1 1024 0  // triangle wave
f 4 0 4096 7 -1 4096 1  // sawtooth

t 0 150  // set tempo to 135

// a 0 0 164

#define REGDRUMS #
// drums
//    inst st dr    amp  crzy idrum
i 101 0    1  15000 0    1
i 101 0    1  5000  1289 3
i 101 .5   1  10000 0    1
i 101 1.5  1  10000 0    1
i 101 2    1  20000 1289 2
i 101 3.5  1  15000 0    1
i 101 4    1  5000  1289 3
i 101 5    1  10000 0    1
i 101 5.5  1  10000 .3   1
i 101 6    1  20000 1289 2    #

#define DRUMSBECOMINGFM #
// drums becoming fm
i 101 0   1 15000 .4   1
i 101 0   1 5000  1289 3
i 101 .5  1 10000 .5   1
i 101 1.5 1 10000 1    1
i 101 2   1 20000 1289 2
i 101 3.5 1 10000 1.5  1
i 101 4   1 5000  1289 3
i 101 5   1 8000  2    1
i 101 5.5 1 6000  2.5  1
i 101 6   1 20000 1000 2
i 101 6.5 1 1000  1000 2
i 101 7   1 5000  1000 2 #

#define DRUMS3 #
//    inst st dr    amp  crzy idrum
i 101 0    1  15000 0    1
i 101 0    1  5000  1289 3
i 101 .5   1  10000 0    1
i 101 1.5  1  10000 .2   1
i 101 2    1  20000 1289 2
i 101 3.5  1  15000 .5   1
i 101 4    1  5000  1289 3
i 101 5    1  10000 1    1
i 101 5.5  1  10000 2    1
i 101 6    1  20000 1289 2    #

#define DRUMS4 #
i 101 0   1 15000 0    1
i 101 0   1 6000  3    1
i 101 0   1 5000  1289 3
i 101 .5  1 4000  3.5  1
i 101 1   1 5000  1289 2
i 101 2   1 20000 1287 2
i 101 2.5 1 5000  4    1
i 101 3   1 3000  5    1
i 101 3   1 5000  1000 3
i 101 3.5 1 5000  6    1
i 101 4   1 5000  7    1
i 101 5.5 1 10000 940  2
i 101 6   1 20000 1000 2
i 101 6.5 1 10000 1000 2
i 101 7   1 10000 950  2 #

#define BORINGDRUMS #
// drums
//    inst st dr    amp  crzy idrum
i 101 0    1  15000 0    1
i 101 0    1  5000  1289 3
i 101 .5   1  10000 0    1
i 101 1.5  1  10000 0    1
i 101 2    1  20000 1289 2
i 101 3.5  1  15000 0    1
i 101 4    1  5000  1289 3
i 101 5    1  10000 0    1
i 101 5.5  1  10000 .3   1
i 101 6    1  20000 1289 2    #

#define SINETHEME1 #
// sine
i 102 0   4 3000 8.18 90 0
i 102 1.5 4 3000 8.21 30
i 102 3   4 3000 8.15 90
i 102 5   4 3000 8.25 20 1 #

#define SINETHEME2 #
// sine part 2
i 102 0   4 3000 8.18 90 0
i 102 1.5 4 3000 8.21 30
i 102 3   4 3000 8.15 90 #

#define SAWTOOTHCHORDS #
// sawtooth chords
i 106 0   .2 5000 8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01
i 106 .5  .2 .    8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01
i 106 1   .2 5000 8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01
i 106 1.5 .2 .    8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01
i 106 2   .2 5000 8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01
i 106 2.5 .2 .    8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01
i 106 3   .2 5000 8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01
i 106 3.5 .2 .    8.09
i 106 .   .2 .    8.04
i 106 .   .2 .    8.01 #

#define GUITARI_ #  // guit I
i 103 .02  1 5000 8.06
i 103 .05  . .    8.09
i 103 0    . .    8.01
i 103 .49  . .    8.06
i 103 .52  . .    8.09
i 103 .5   . .    8.01
i 103 1.5  . .    8.06
i 103 1.47 . .    8.09
i 103 1.53 . .    8.01
i 103 3.51 . .    8.06
i 103 3.5  . .    8.09
i 103 3.52 . .    8.01
i 103 4.5  . .    8.06
i 103 4.46 . .    8.09
i 103 4.51 . .    8.01
i 103 7    . .    8.06
i 103 7.02 . .    8.09
i 103 6.99 . .    8.01
i 103 7.5  . .    8.06
i 103 7.47 . .    8.09
i 103 7.51 . .    8.01
#

#define GUITARV_ #  // guit V
i 103 .02  1 5000 8.04
i 103 .05  . .    8.08
i 103 0    . .    8.01
i 103 .49  . .    8.04
i 103 .52  . .    8.08
i 103 .5   . .    8.01
i 103 1.5  . .    8.04
i 103 1.47 . .    8.08
i 103 1.53 . .    8.01
i 103 3.51 . .    8.04
i 103 3.5  . .    8.08
i 103 3.52 . .    8.01
i 103 4.5  . .    8.04
i 103 4.46 . .    8.08
i 103 4.51 . .    8.01
i 103 7    . .    8.04
i 103 7.02 . .    8.08
i 103 6.99 . .    8.01
i 103 7.5  . .    8.04
i 103 7.47 . .    8.08
i 103 7.51 . .    8.01
#

#define GUITARIV_ #  // guit IV
i 103 .02  1 5000 8.02
i 103 .05  . .    8.06
i 103 0    . .    7.99
i 103 .49  . .    8.02
i 103 .52  . .    8.06
i 103 .5   . .    7.99
i 103 1.5  . .    8.02
i 103 1.47 . .    8.06
i 103 1.53 . .    7.99
i 103 3.51 . .    8.02
i 103 3.5  . .    8.06
i 103 3.52 . .    7.99
i 103 4.5  . .    8.02
i 103 4.46 . .    8.06
i 103 4.51 . .    7.99
i 103 7    . .    8.02
i 103 7.02 . .    8.06
i 103 6.99 . .    7.99
i 103 7.5  . .    8.02
i 103 7.47 . .    8.06
i 103 7.51 . .    7.99
#

#define GUITARII_ #  // guit II
i 103 .02  1 5000 8.08
i 103 .05  . .    8.11
i 103 0    . .    8.02
i 103 .49  . .    8.08
i 103 .52  . .    8.11
i 103 .5   . .    8.02
i 103 1.5  . .    8.08
i 103 1.47 . .    8.11
i 103 1.53 . .    8.02
i 103 3.51 . .    8.08
i 103 3.5  . .    8.11
i 103 3.52 . .    8.02
i 103 4.5  . .    8.08
i 103 4.46 . .    8.011
i 103 4.51 . .    8.02
i 103 7    . .    8.08
i 103 7.02 . .    8.11
i 103 6.99 . .    8.02
i 103 7.5  . .    8.08
i 103 7.47 . .    8.11
i 103 7.51 . .    8.03
#

#define BASSI_ #
// bass
i 105 0   .8 2000 6.04
i 105 .5  1  .    6.06
i 105 1.5 .  .    6.06
i 105 3.5 .  .    6.04
i 105 6   .  .    6.04
i 105 6.5 .  .    6.06 #

#define BASSV_ #
// bass
i 105 0   .8 2000 6.04
i 105 .5  1  .    6.01
i 105 1.5 .  .    6.04
i 105 3.5 .  .    6.04
i 105 4.5 .  .    6.01 #

#define BASSIV_ #
// bass
i 105 0   .8 2000 6.02
i 105 .5  1  .    6.02
i 105 1.5 .  .    6.02
i 105 3.5 .  .    6.02
i 105 4.5 .  .    6.02

#

#define CHILLBASS #
// bass
i 105 0   .8 4000 6.04
i 105 1   1  .    6.06
i 105 3.5 1  .    6.04
i 105 5   1  .    6.06 #

#define CHILLV_ #
// bass
i 105 0   .8 4000 6.04
i 105 1   1  .    6.01
i 105 3.5 1  .    6.04
i 105 5   1  .    6.01 #

#define BREAKITDOWN #
// break it down
i 101 0   1 5000 950  2
i 101 .5  1 5000 9000 2
i 101 1   1 5000 940  2
i 101 5   1 5000 930  2
i 101 5.5 1 5000 8800 2
i 101 6   1 5000 910  2
i 101 6.5 1 5000 9000 2 #

#define BREAKITDOWN2 #
// break it down 2
i 101 0   1 5000 950  2
i 101 .5  1 5000 9000 2
i 101 1   1 5000 940  2
i 101 5   1 5000 930  2
i 101 5.5 1 5000 8800 2
i 101 6   1 5000 910  2
i 101 6.5 1 5000 9000 2 #

#define DRUMHIT #
i 101 0   1 15000 0    1
i 101 0   1 5000  1289 3
i 101 .5  1 10000 0    1
i 101 1.5 1 10000 0    1
i 101 2   1 20000 1289 2 #

// start song

i 199 0 240
i 198 0 240
i 197 0 16
i 196 0 240

$SAWTOOTHCHORDS.

b 8

$SAWTOOTHCHORDS.

b 16
i 197 0 16
$SAWTOOTHCHORDS.
$REGDRUMS.

b 24

$DRUMSBECOMINGFM.
$SAWTOOTHCHORDS.
b 32

$DRUMS3.

b 40

$DRUMS4.

b 48
$BREAKITDOWN.
$SINETHEME1.

b 56
$BREAKITDOWN2.
$SINETHEME2.

b 64
$REGDRUMS.
$SINETHEME1.

b 72
$REGDRUMS.
$SINETHEME2.

b 80
$SINETHEME1.
$REGDRUMS.

b 88
$DRUMSBECOMINGFM.
$SINETHEME2.

b 96
$SINETHEME1.
$DRUMS3.

b 104
$SINETHEME2.
$DRUMS4.

b 112
$BREAKITDOWN.

b 120
$BREAKITDOWN2.

b 128
$GUITARI_.

b 136
$GUITARV_.

b 144
$GUITARIV_.

b 152

b 160
$GUITARI_.
$BASSI_.

b 168
$GUITARV_.
$BASSV_.

b 176
$GUITARIV_.
$BASSIV.

b 184
// grain
i 104 0 8 500 1000

b 192
$GUITARI_.
i 197 0 16
$SAWTOOTHCHORDS.
$REGDRUMS.
$BASSI_.

b 200
$GUITARV_.
$SAWTOOTHCHORDS.
$REGDRUMS.
$BASSV_.

b 208
$GUITARIV_.
i 197 0 16
$SAWTOOTHCHORDS.
$REGDRUMS.
$BASSIV_.

b 216
$DRUMS4.
</CsScore>
</CsoundSynthesizer>
