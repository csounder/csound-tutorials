<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2708-modern.csd: A De-Esser
// Erez Webman. From The Csound Book, CD-ROM chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Release@global:i = ftgen(2, 0, 4097, 6, 1, 4097, 0)  // RELEASE CURVE

instr 1                       // de-esser: a compressor with a side chain
  thresh:i = p4
  ratio:i = 1 / p5
  attack:i = p6
  irelease:i = p7
  ain:a = diskin2:a("speech.wav", 1)
  // the side chain: high-pass at 1500 HZ, and 12 db more from 5 to 9 khz
  side:a = butterhp(ain, 1500)
  side = butterhp(side, 1500)
  ess:a = butterbp(side, 6700, 4000)
  side = side + ess * ampdb(12)
  // 3. envelope follower. 3.1 initialization
  relcrvi:i = 2               // table of the release curve
  relcrvs:i = 4096            // its size
  ptime:k init 0              // time of the last peak
  kpeak:k init 0              // its value
  time:k = line:k(0, p3, p3)  // a clock
  // 3.2 main envelope follower
  kin:k = downsamp(side)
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
  env = rval                  // follow the release curve
cont:
  // 4. gain reduction unit
  atckfr:i = 1 / attack
  envd:k = dbamp(env + 0.000001)
  kreduce:k = (envd >= thresh ? (envd - thresh) * (ratio - 1) : 0)
  areduce:a = interp(kreduce)
  areduce = butterlp(areduce, atckfr) // apply the attack response
  aout:a = ain * ampdb(areduce)
  outall (p8 == 0 ? aout : ain - aout)
endin
</CsInstruments>
<CsScore>
// WITHOUT DE-ESSING
//ins  strt  dur  thresh  ratio  attack  release  what
i 1    0     6    0       1      .003    .009     0

// WITH
//ins  strt  dur  thresh  ratio  attack  release  what
i 1    6.2   6    -20     10     .003    .009     0

// ONLY WHAT IT TOOK AWAY
//ins  strt  dur  thresh  ratio  attack  release  what
i 1    12.4  6    -20     10     .003    .009     1
</CsScore>
</CsoundSynthesizer>
