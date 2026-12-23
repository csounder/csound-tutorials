<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2706-modern.csd: A Compressor That Looks Ahead
// Erez Webman. From The Csound Book, CD-ROM chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Release@global:i = ftgen(2, 0, 4097, 6, 1, 4097, 0)  // RELEASE CURVE

instr 1              // read the sound file, for all
  gsig@global:a = diskin2:a("guitar.wav", 1)
endin

instr 2              // look-ahead peak detection net
  lookahd:i = p4     // look-ahead window, in seconds
  detid:i = p5       // id of this detector, from 0
  detnum:i = p6      // number of detectors, up to 10
  overlap:i = 4 / sr
  delta:i = 2 / sr
  // window size of this detector, in seconds
  winsize:i = (detid == detnum - 1 ? lookahd / detnum - delta : lookahd / detnum + overlap)
  idelay:i = lookahd * 1000 * detid / detnum
  ptime:k init 0     // time of the current peak
  pval:k init 0      // its value
  time:k = line:k(0, p3, p3)
  glap0@global:k init 0
  glap1@global:k init 0
  glap2@global:k init 0
  glap3@global:k init 0
  glap4@global:k init 0
  glap5@global:k init 0
  glap6@global:k init 0
  glap7@global:k init 0
  glap8@global:k init 0
  glap9@global:k init 0
  // the signal, later for every detector
  ain:a = vdelay(gsig, idelay, idelay + 1)
  kin:k = downsamp(ain)
  kin = abs(kin)
  // if the peak has expired, replace it with the current level
  pval = (ptime < time - winsize ? kin : pval)
  ptime = (ptime < time - winsize ? time : ptime)
  // if the current sample is higher, it is the new peak
  ptime = (kin >= pval ? time : ptime)
  pval = (kin >= pval ? kin : pval)
  // update the list of peaks
  glap0 = (detid == 0 ? pval : glap0)
  glap1 = (detid == 1 ? pval : glap1)
  glap2 = (detid == 2 ? pval : glap2)
  glap3 = (detid == 3 ? pval : glap3)
  glap4 = (detid == 4 ? pval : glap4)
  glap5 = (detid == 5 ? pval : glap5)
  glap6 = (detid == 6 ? pval : glap6)
  glap7 = (detid == 7 ? pval : glap7)
  glap8 = (detid == 8 ? pval : glap8)
  glap9 = (detid == 9 ? pval : glap9)
endin

instr 3              // envelope follower and compressor
  thresh:i = p4      // threshold, in db (0 or less)
  ratio:i = 1 / p5   // ratio, 1 or more
  attack:i = 1 / p6  // attack, in seconds
  irelease:i = p7    // release, in seconds
  reamp:i = ampdb(p8) // compensation, in db
  lookahd:i = p9     // look-ahead, in seconds
  relcrvi:i = 2      // table of the release curve
  relcrvs:i = 4096   // its size
  idelay:i = lookahd * 1000
  rtime:k init 0     // start of this release stage
  pval:k init 0      // value of the current peak
  env:k init 0
  time:k = line:k(0, p3, p3)
  ain:a = vdelay(gsig, idelay, idelay + 1)
  kin:k = downsamp(ain)
  kin = abs(kin)
  // the highest look-ahead peak
  lapval:k = glap0
  lapval = (glap1 > lapval ? glap1 : lapval)
  lapval = (glap2 > lapval ? glap2 : lapval)
  lapval = (glap3 > lapval ? glap3 : lapval)
  lapval = (glap4 > lapval ? glap4 : lapval)
  lapval = (glap5 > lapval ? glap5 : lapval)
  lapval = (glap6 > lapval ? glap6 : lapval)
  lapval = (glap7 > lapval ? glap7 : lapval)
  lapval = (glap8 > lapval ? glap8 : lapval)
  lapval = (glap9 > lapval ? glap9 : lapval)
  // calculate the release value
  index:k = relcrvs * (time - rtime) / irelease
  index = (index >= relcrvs - 1 ? relcrvs - 1 : index)
  weight:k = tablei:k(index, relcrvi)
  rval:k = weight * pval
  // if a higher peak is coming, freeze the envelope
  rval = (lapval >= env ? env : rval)
  rtime = (lapval >= env ? time : rtime)
  pval = (lapval >= env ? env : pval)
  // update the envelope
  env = rval
  if rval > kin kgoto noattack
  pval = kin         // a new peak
  env = kin
  rtime = time
noattack:
  // hard-knee gain reduction unit
  envd:k = dbamp(env + 0.000001)
  kreduce:k = (envd >= thresh ? (envd - thresh) * (ratio - 1) : 0)
  areduce:a = interp(kreduce)
  areduce = butterlp(areduce, attack) // apply the attack
  aout:a = ain * ampdb(areduce) * reamp
  outall aout
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     5
i 1    5.2   5
//ins  strt  dur   ahead  id  number
i 2    0     5.05  .05    0   10
i 2    0     5.05  .05    1   10
i 2    0     5.05  .05    2   10
i 2    0     5.05  .05    3   10
i 2    0     5.05  .05    4   10
i 2    0     5.05  .05    5   10
i 2    0     5.05  .05    6   10
i 2    0     5.05  .05    7   10
i 2    0     5.05  .05    8   10
i 2    0     5.05  .05    9   10
i 2    5.2   5.05  .05    0   10
i 2    5.2   5.05  .05    1   10
i 2    5.2   5.05  .05    2   10
i 2    5.2   5.05  .05    3   10
i 2    5.2   5.05  .05    4   10
i 2    5.2   5.05  .05    5   10
i 2    5.2   5.05  .05    6   10
i 2    5.2   5.05  .05    7   10
i 2    5.2   5.05  .05    8   10
i 2    5.2   5.05  .05    9   10
//ins  strt  dur   thresh  ratio  attack  release  comp  ahead
i 3    0     5.05  -20     4      .001    .1       6     .05
i 3    5.2   5.05  -30     8      .001    .03      14    .05
</CsScore>
</CsoundSynthesizer>
