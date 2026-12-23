<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2704-modern.csd: A Simple Compressor
// Erez Webman. From The Csound Book, CD-ROM chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

instr 1
  thresh:i = p4        // threshold, in db (-96 to 0)
  ratio:i = 1 / p5     // ratio, 1 or more
  attack:i = p6        // attack time, in seconds
  irelease:i = p7      // release time, in seconds
  reamp:i = ampdb(p8)  // compensation, in db
  ain:a = diskin2:a("guitar.wav", 1)
  // 3. envelope follower
  ita:i = 1 / (attack * sr)
  itr:i = 1 / (irelease * sr)
  env:k init 0
  kin:k = downsamp(ain)
  kin = abs(kin)
  env = (kin > env ? env * (1 - ita) + kin * ita : env * (1 - itr))
  // 4. gain reduction unit
  envd:k = dbamp(env + 0.000001)
  kreduce:k = (envd >= thresh ? (envd - thresh) * (ratio - 1) : 0)
  areduce:a = interp(kreduce)
  aout:a = ain * ampdb(areduce) * reamp
  outall aout
endin
</CsInstruments>
<CsScore>
// NO COMPRESSION
//ins  strt  dur  thresh  ratio  attack  release  comp
i 1    0     5    0       1      .001    .1       0

// THE SETTINGS OF THE CHAPTER
//ins  strt  dur  thresh  ratio  attack  release  comp
i 1    5.2   5    -20     4      .001    .1       0

// MORE, WITH COMPENSATION
//ins  strt  dur  thresh  ratio  attack  release  comp
i 1    10.4  5    -30     6      .001    .1       12
</CsScore>
</CsoundSynthesizer>
