<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2707-modern.csd: Compressor, Gate, Expander: One Table
// Erez Webman. From The Csound Book, CD-ROM chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Release@global:i  = ftgen(2, 0, 4097, 6, 1, 4097, 0)  // RELEASE CURVE
Straight@global:i = ftgen(11, 0, 97, -7, -96, 96, 0)  // OUTPUT = INPUT
SoftKnee@global:i = ftgen(12, 0, 97, -7, -96, 66, -30, 6, -25, 6, -21, 6, -18.5, 12, -16)  // SOFT-KNEE COMPRESSOR
Gate@global:i     = ftgen(13, 0, 97, -7, -96, 60, -96, 0, -36, 36, 0)  // NOISE GATE, BELOW -36 DB
CompExp@global:i  = ftgen(14, 0, 97, -7, -96, 36, -90, 20, -40, 20, -20, 20, -13)  // COMPRESSOR AND EXPANDER
Inverse@global:i  = ftgen(15, 0, 97, -7, -96, 26, -50, 46, -26, 24, 0)  // INVERSE EXPANDER

instr 1
  trans:i = p4         // table of the transfer function
  attack:i = p5        // attack time, in seconds
  irelease:i = p6      // release time, in seconds
  reamp:i = ampdb(p7)  // compensation, in db
  ain:a = diskin2:a("speech.wav", 1)
  // 3. envelope follower. 3.1 initialization
  relcrvi:i = 2        // table of the release curve
  relcrvs:i = 4096     // its size
  ptime:k init 0       // time of the last peak
  kpeak:k init 0       // its value
  time:k = line:k(0, p3, p3) // a clock
  // 3.2 main envelope follower
  kin:k = downsamp(ain)
  kin = abs(kin)
  // 3.3 calculate the release weight
  index:k = relcrvs * (time - ptime) / irelease
  index = (index >= relcrvs - 1 ? relcrvs - 1 : index)
  weight:k = tablei:k(index, relcrvi)
  rval:k = weight * kpeak
  if rval > kin kgoto releasestage
  // 3.4 attack stage: a new peak
  ptime = time
  kpeak = kin
  env:k = kin
  kgoto cont
  // 3.5 release stage
releasestage:
  env = rval           // follow the release curve
cont:
  // 4. gain reduction unit
  atckfr:i = 1 / attack
  envd:k = dbamp(env + 0.000001)
  // the transfer function: input level to output level, in db
  outd:k = tablei:k(envd + 96, trans)
  reduce:a = interp(outd - envd)
  reduce = butterlp(reduce, atckfr)
  aout:a = ain * ampdb(reduce) * reamp
  outall aout
endin
</CsInstruments>
<CsScore>
// NO CHANGE
//ins  strt  dur  table  attack  release  comp
i 1    0     6    11     .001    .1       0

// SOFT-KNEE COMPRESSOR
//ins  strt  dur  table  attack  release  comp
i 1    6.2   6    12     .001    .1       9

// NOISE GATE
//ins  strt  dur  table  attack  release  comp
i 1    12.4  6    13     .001    .1       0

// COMPRESSOR AND EXPANDER
//ins  strt  dur  table  attack  release  comp
i 1    18.6  6    14     .001    .1       6

// INVERSE EXPANDER
//ins  strt  dur  table  attack  release  comp
i 1    24.8  6    15     .001    .1       0
</CsScore>
</CsoundSynthesizer>
