<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2705-modern.csd: A Better Envelope Follower
// Erez Webman. From The Csound Book, CD-ROM chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Release@global:i = ftgen(2, 0, 4097, 6, 1, 4097, 0)  // RELEASE CURVE

instr 1
  thresh:i = p4               // threshold, in db (-96 to 0)
  ratio:i = 1 / p5            // ratio, 1 or more
  attack:i = p6               // attack time, in seconds
  irelease:i = p7             // release time, in seconds
  reamp:i = ampdb(p8)         // compensation, in db
  ain:a = diskin2:a("guitar.wav", 1)
  // 3. envelope follower. 3.1 initialization
  relcrvi:i = 2               // table of the release curve
  relcrvs:i = 4096            // its size
  ptime:k init 0              // time of the last peak
  kpeak:k init 0              // its value
  time:k = line:k(0, p3, p3)  // a clock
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
  env = rval                  // follow the release curve
cont:
  // 4. gain reduction unit
  atckfr:i = 1 / attack
  envd:k = dbamp(env + 0.000001)
  kreduce:k = (envd >= thresh ? (envd - thresh) * (ratio - 1) : 0)
  areduce:a = interp(kreduce)
  areduce = butterlp(areduce, atckfr) // apply the attack response
  aout:a = ain * ampdb(areduce) * reamp
  outall aout
endin
</CsInstruments>
<CsScore>
// THE SETTINGS OF THE CHAPTER
//ins  strt  dur  thresh  ratio  attack  release  comp
i 1    0     5    -20     4      .001    .1       0

// MORE, WITH COMPENSATION
//ins  strt  dur  thresh  ratio  attack  release  comp
i 1    5.2   5    -30     6      .001    .1       12

// A SLOW ATTACK LETS THE PLUCKS THROUGH
//ins  strt  dur  thresh  ratio  attack  release  comp
i 1    10.4  5    -30     6      .05     .1       9
</CsScore>
</CsoundSynthesizer>
