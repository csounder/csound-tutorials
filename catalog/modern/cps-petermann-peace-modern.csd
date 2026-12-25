<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-petermann-peace-modern.csd: Peace
// Darius Petermann. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// sr        =         44100
// kr        =         4410

gdisto@global:a init 0
gdelay@global:a init 0
grvbL@global:a init 0
grvbR@global:a init 0
grvbLDly@global:a init 0
grvbRDly@global:a init 0
gMelo@global:a init 0

glastRandom@global:k init 0

turnon 99
turnon 100
turnon 101
turnon 102

gsaw@global:i = ftgen(0, 0, 4096, 11, 80, 1, 0.9)
gcos@global:i = ftgen(0, 0, 4096, 11, 1)
geqffn@global:i = ftgen(0, 0, 4097, 7, -1, 4096, 1)
geqlfn@global:i = ftgen(0, 0, 4097, 7, -1, 4096, 1)
geqqfn@global:i = ftgen(0, 0, 4097, 7, -1, 4096, 1)

gifn@global:i = ftgen(0, 0, 257, 9, 0.5, 1, 270, 1.5, 0.33, 90, 2.5, 0.2, 270, 3.5, 0.143, 90, 4.5, 0.111, 270)
instr 1999                                         // the end
  event_i "e", 0, 141
endin

instr 1

  DownExp:a = (1 - abs(40 * gMelo))                // downward expander variable defined here according to the signal of the melody

  cps:k = p4
  kamp:k = 0.9
  attack:i = p5
  volumeEnv:i = p6
  Sustain:i = p7
  irelease:i = p8
  cutoff:k = p9
  EnvelopeFlag:i = p10

  aL:a = oscbnk(cps, 0, 0.005 * cps, 0, 10, rnd(1), 0, 1, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, gsaw, gcos, gcos, geqffn, geqlfn, geqqfn)
  aR:a = oscbnk(cps, 0, 0.005 * cps, 0, 10, rnd(1), 0, -1, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, gsaw, gcos, gcos, geqffn, geqlfn, geqqfn)

  kamp = port(kamp, 0.05)
  aamp:a = interp(kamp)

  cfoct:k = (8 * kamp) + 6

  aL = tonex(aL, cpsoct(cfoct), 2)                 // apply low pass filtering (tone control)
  aR = tonex(aR, cpsoct(cfoct), 2)                 // apply low pass filtering (tone control)

  kadsr:k = linseg:k(0, attack, volumeEnv, Sustain, volumeEnv, irelease, 0)

  aL = aL * kadsr * aamp * 0.9
  aR = aR * kadsr * aamp * 0.9

  if (EnvelopeFlag == 0) then
  envFilter:k = linseg:k(0, 2 * (p3 / 3), 1.0)

  else
  envFilter = linseg:k(0, 10, 1.0)

  endif

  LadderL:a = lowpass2(aL, envFilter * cutoff, 1)  // apply low pass filtering to smooth out transition in the score
  LadderR:a = lowpass2(aR, envFilter * cutoff, 1)  // apply low pass filtering to smooth out transition in the score

  outL:a = clip(LadderL, 0, 0dbfs)
  outR:a = clip(LadderR, 0, 0dbfs)

  dly:a = delay((outL + outR), 0.002)
  newDownExp:a = lowpass2(DownExp, 40, 1)

  // printk 0.1, k(aDownExp)
  outs (outL + dly) * newDownExp, (outR + dly) * newDownExp
  vincr grvbL, outL
  vincr grvbR, outR
  vincr gdelay, outL
  vincr gdelay, outR

endin

instr 2
  noteArray:k[] init 16
  noteArray = fillarray:k(196 * 2, 220 * 2, 246 * 2, 261 * 2, 293 * 2, 329 * 2, 369 * 2, 392 * 2, 220 * 4, 246 * 4, 261 * 4, 329 * 4, 369 * 4)

  kpitch:k = p4
  amp:i = p5
  ifn:i = p6
  attack:i = p7
  sustain:i = p8
  irelease:i = p9
  reverbLvl:k = p10
  delayLvl:k = p11
  distoLvl:k = p12
  cutoff:k = p13

  env:a = linseg:a(0, attack, 0.2, sustain, 0.2, irelease, 0)
  a2:a = oscil:a(env, noteArray[kpitch], ifn)
  a3:a = oscil:a(env, (noteArray[kpitch] / 2.0), 2)
  a1:a = lowpass2((a2 + a3), cutoff, 1)
  a1 = dcblock(a1)
  outs a1 * amp, a1 * amp

  gMelo = a1 * amp

  vincr grvbL, a1 * reverbLvl
  vincr grvbR, a1 * reverbLvl
  vincr gdelay, a1 * delayLvl
  vincr gdelay, a1 * delayLvl
  vincr gdisto, a1 * distoLvl
  vincr gdisto, a1 * distoLvl
endin

instr 3
  randL:i = random:i(0, 1)
  randR:i = (1.0 - randL)

  freq:i = p4
  hrd:i = 0.3
  pos:i = 0.561
  imp:i = 3
  vibf:k = 2.0
  vamp:k = 0.05
  vibfn:i = 1
  dec:i = 0.5
  reso:k = p5
  cutoff:k = p6
  amp:i = p7
  reverbLvl:k = p8
  delayLvl:k = p9
  distoLvl:k = p10

  a1:a = marimba(1.5, freq, hrd, pos, imp, vibf, vamp, vibfn, dec, 0.1, 0.1)
  low:a, high:a, band:a svfilter a1, cutoff, reso
  EnvAmp:k = linseg:k(0, 0.001, amp, 0.2, 0)
  outFnl:a = clip(high, 0, 0dbfs)
  outFnlL:a = outFnl * randL * 0.5
  outFnlR:a = outFnl * randR * 0.5
  outs EnvAmp * outFnlL, EnvAmp * outFnlR

  vincr grvbL, outFnlL * reverbLvl
  vincr grvbR, outFnlR * reverbLvl
  vincr gdelay, outFnlL * delayLvl
  vincr gdelay, outFnlR * delayLvl
  vincr gdisto, outFnlL * distoLvl
  vincr gdisto, outFnlR * distoLvl

endin

instr 4
  noteArray:k[] init 13
  noteArray = fillarray:k(196 * 2, 220 * 2, 246 * 2, 261 * 2, 329 * 2, 329 * 2, 369 * 2, 392 * 2, 220 * 4, 246 * 4, 329 * 4, 329 * 4, 369 * 4)

  kmetro:k = p4
  reso:k = p5
  amp:i = p6
  reverbLvl:k = p9
  delayLvl:k = p10
  distoLvl:k = p11

  pitchRand:k = random:k(0, 12)                    // here I produce a random number that goes from 0-7 to be able to choose from the noteArray randomly
  cutoffRand:k = random:k(p7, p8)                  // random number is assigned to cutoff freq of instrument2, the min and max values have been assigned to pfield

  if (glastRandom == 2 || glastRandom == 9) then
  pitchRand = 4
  endif

  glastRandom = pitchRand
  pitchPickUp:k = noteArray[pitchRand]
  trig:k = metro(kmetro)
  if trig == 1 then
  event "i", 3, 0, 3, pitchPickUp, reso, cutoffRand, amp / 10.0, reverbLvl, delayLvl, distoLvl
  endif
  trig = 0

endin

instr 5

  irelease:i = p5
  reverbLvl:k = p6
  delayLvl:k = p7
  distoLvl:k = p8
  cutoff:k = p9
  amp:i = p10

  env:k = linseg:k(1, irelease, 0)
  Pitchenv:k = expon:k(1, 0.9, 0.001)
  a1:a = oscil:a(env, p4 * Pitchenv, 1)

  a2:a = lowpass2(a1, cutoff, 1)
  a3:a = clip(a2, 0, 0dbfs)
  outs a3 * amp, a3 * amp
  vincr grvbL, a3 * reverbLvl
  vincr grvbR, a3 * reverbLvl
  vincr gdelay, a3 * delayLvl
  vincr gdelay, a3 * delayLvl
  vincr gdisto, a3 * distoLvl
  vincr gdisto, a3 * distoLvl
endin

instr 6
  reverbLvl:k = p5
  delayLvl:k = p6
  distoLvl:k = p7
  amp:i = p8
  ims:i = 1000

  env:k = linseg:k(0, 0.4, 1, 0.4, 0)
  a1:a = oscili:a(env * 0.58, 2 * p4, 1)
  a2:a = oscili:a(env * 0.12, p4 * 20, 1)
  a3:a = oscili:a(env * 0.60, p4 * 2, 1)
  a4:a = oscili:a(env * 0.75, p4 * 8, 1)
  a5:a = oscili:a(env * 0.67, p4 * 2, 1)
  a6:a = oscili:a(env * 0.32, p4 * 4, 1)
  a7:a = oscili:a(env * 0.78, p4 * 4, 1)
  a8:a = oscili:a(env * 0.56, p4 * 6, 1)
  a9:a = oscili:a(env * 0.63, p4 * 2, 1)
  a10:a = oscili:a(env * 0.89, p4 * 4, 1)
  bell:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10) / 20
  outFnl:a = clip(bell, 0, 0dbfs)

  outs outFnl * amp, outFnl * amp

  gMelo = outFnl * amp

  vincr grvbL, outFnl * reverbLvl
  vincr grvbR, outFnl * reverbLvl
  vincr gdelay, outFnl * delayLvl
  vincr gdelay, outFnl * delayLvl
  vincr gdisto, outFnl * distoLvl
  vincr gdisto, outFnl * distoLvl
endin

instr 99

  denorm grvbL
  denorm grvbR
  outL:a, outR:a reverbsc grvbL * 0.4, grvbR * 0.4, 0.95, 15000, 44100, 0.4

  outs outL, outR

  // aoutL dcblock aoutL
  // aoutR dcblock aoutR
  outLFnl:a = clip(outL, 0, 0dbfs)
  outRFnl:a = clip(outR, 0, 0dbfs)
  clear grvbL
  clear grvbR

endin

instr 100

  dellevel:i = 0.5
  deltime:i = 1 * 0.33333

  gdelay = gdelay * dellevel
  sec:a = delay(gdelay, deltime)

  outFnl:a = clip(sec, 0, 0dbfs)

  outs outFnl, outFnl

  clear gdelay
endin

instr 101

  denorm gdisto
  freq:k = oscili:k(5500, 7000, 1)
  aout:a = distort(gdisto * 0.8, 1, gifn)
  outFnl:a = clip(aout, 0, 0dbfs)
  outs outFnl * 0.5, outFnl * 0.5
  clear gdisto
endin

instr 102

endin
</CsInstruments>
<CsScore>
i 1999 0 141  // stops after 141 seconds
f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
f 3 0 0 1 "marmstk1.wav" 0 4 0
f 4 0 4096 10 1 0.333 0.2 0.143 0.111 0.0909 0.077 0.0666 0.0588

// P4=freq p5=attack p6=amp p7=sustain p7=release p8=cutoff p9=envflag

{ 2 CNT
i 1 [0.00 + 24 * $CNT.] 16 165 9.0 0.9 3.0 1.0 [25 + 20 * $CNT.] 0
i 1 [0.00 + 24 * $CNT.] 16 196 9.0 0.9 3.0 1.0 [25 + 20 * $CNT.] 0
i 1 [0.00 + 24 * $CNT.] 16 392 9.0 0.9 3.0 1.0 [25 + 20 * $CNT.] 0

i 1 [11.00 + 24 * $CNT.] 8 [147+($CNT*147)] 0.1 0.95 4.0 1.0 [25 + 50 * $CNT.] 0
i 1 [11.00 + 24 * $CNT.] 8 185              0.1 0.9  4.0 1.0 [25 + 20 * $CNT.] 0
i 1 [11.00 + 24 * $CNT.] 8 370              0.1 0.9  4.0 1.0 [25 + 20 * $CNT.] 0

i 1 [12.00 + 24 * $CNT.] 19 165 0.1 0.9 16.0 1.0 [25 + 20 * $CNT.] 0
i 1 [12.00 + 24 * $CNT.] 19 196 0.1 0.9 16.0 1.0 [25 + 20 * $CNT.] 0
i 1 [12.00 + 24 * $CNT.] 19 392 0.1 0.9 16.0 1.0 [25 + 20 * $CNT.] 0
}

{ 3 CNT2
i 1 [48.00 + 24 * $CNT2.] 16 165 3.0 0.4 9.0 1.0 50 0
i 1 [48.00 + 24 * $CNT2.] 16 196 3.0 0.4 9.0 1.0 50 0
i 1 [48.00 + 24 * $CNT2.] 16 392 3.0 0.4 9.0 1.0 50 0

i 1 [48 + 11.00 + 24 * $CNT2.] 8 [147+($CNT2*147)] 0.1 0.4 4.0 1.0 50 0
i 1 [48 + 11.00 + 24 * $CNT2.] 8 185               0.1 0.4 4.0 1.0 50 0
i 1 [48 + 11.00 + 24 * $CNT2.] 8 370               0.1 0.4 4.0 1.0 50 0

i 1 [48 + 12.00 + 24 * $CNT2.] 19 [165+($CNT2*(165))] 0.1 0.4 17.0 1.0 50 0
i 1 [48 + 12.00 + 24 * $CNT2.] 19 196                 0.1 0.4 17.0 1.0 50 0
i 1 [48 + 12.00 + 24 * $CNT2.] 19 392                 0.1 0.4 17.0 1.0 50 0
}

i 1 120 16 165 3.0 0.5 9.0 1.0 70 0
i 1 120 16 196 3.0 0.5 9.0 1.0 70 0
i 1 120 16 392 3.0 0.5 9.0 1.0 70 0

i 1 131 8 147 0.1 0.5 4.0 1.0 70 0
i 1 131 8 185 0.1 0.5 4.0 1.0 70 0
i 1 131 8 370 0.1 0.5 4.0 1.0 70 0

i 1 132 4 165 0.1 0.5 2.0 1.0 70 0
i 1 132 4 196 0.1 0.5 2.0 1.0 70 0
i 1 132 4 392 0.1 0.5 2.0 1.0 70 0

i 1 133 8 165 0.2 0.5 4.0 1.0 70 0
i 1 133 8 196 0.2 0.5 4.0 1.0 70 0
i 1 133 8 392 0.2 0.5 4.0 1.0 70 0

// P4=metro p5=reso p6=amp p7=minrand p8=maxrand  p9=filtertype p10=rvb p11=delay  p12=disto
i 4 0 1  5 1 0.0 5000 6000 0.2 0.0 0
i 4 + 1  5 1 0.0 <    <    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 <    <    <   <   0
i 4 . 1  5 1 0.0 8000 9000 0.5 0.0 0
i 4 + 1  5 1 0.0 >    >    <   <   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 >    >    <   <   0
i 4 . 1  5 1 0.0 8000 9000 0.3 0.0 0
i 4 . 36 5 1 0.0 8000 9000 0.3 0.0 0

// a 0 0 132
// OSTINATO USING INSTR 2
// P4=freq p5=amp p6=fn p7=attack p8=sustain p9=release p10=rverb p11=delay p12=disto   p13=cutoff
i 2 56   5 11 0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 60.5 5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 69   5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 72.5 5 5  0.3 4 1 1 3 0.5 0.0 0.0 200

i 2 83 5 11 0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 87 5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 95 5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 98 5 5  0.3 4 1 1 3 0.5 0.0 0.0 200

i 2 124 3 7 0.3 4 1 0.2 1.0 0.5 0.0 0.0 300
i 2 126 3 9 0.3 4 1 0.2 1.0 0.5 0.0 0.0 250
i 2 128 3 5 0.3 4 1 0.2 1.0 0.5 0.0 0.0 300
i 2 130 3 8 0.3 4 1 0.2 1.0 0.5 0.0 0.0 350
i 2 132 3 4 0.3 4 1 0.2 1.0 0.5 0.0 0.0 400
i 2 135 7 5 0.3 4 1 0.2 3   0.5 0.0 0.0 450

// DEEP KICK USING INSTR 5
// P4=punch p5=release p6=rvb p7=delay p8=disto p9=cutoff p10=amp

i 5 0 11 100 10 0.3 0.0 0.1 70 0.0

// FM BELL KICK USING INSTR 6
// P4=freq  p5=rvb  p6=delay p7=disto     p8=amp

i 6 105   3 196   0.1 0 0 0
i 6 106.1 3 246.5 0.1 0 0 0
i 6 107.2 3 164.5 0.1 0 0 0
i 6 108.5 3 220   0.1 0 0 0
i 6 110   3 146.5 0.1 0 0 0
i 6 112   7 164.5 0.1 0 0 0

i 6 133 3 293   0.1 0 0 0
i 6 142 3 146.5 0.1 0 0 0
i 6 148 7 164.5 0.1 0 0 0
</CsScore>
</CsoundSynthesizer>
