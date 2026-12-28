<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-paul-keys-modern.csd: Paul Stretch on the Keys
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Paul Stretch on the Keys
// made for this library by Dr.B & Dr.C, December 2026
// after the algorithm of Nasca Octavian Paul (2006): take a long window of the sound,
// keep how loud each frequency is, throw the phases away, and take new ones by chance.

seed 0
gSnd1@global:i = ftgen(1, 0, 0, 1, "celloop1.wav", 0, 0, 1)
gSnd2@global:i = ftgen(2, 0, 0, 1, "hamlet.aif", 0, 0, 1)
gSnd3@global:i = ftgen(3, 0, 0, 1, "drumsMlp.wav", 0, 0, 1)
gSnd4@global:i = ftgen(4, 0, 0, 1, "altosax.aif", 0, 0, 1)
giN@global:i = 8192       // the window: a fifth of a second
gHann@global:i = ftgen(0, 0, giN, 20, 2)

opcode Smear(read:k, rate:k, snd:i, off:i):a // one stream of windows
  kIn:k[] init giN
  kOut:k[] init giN
  Win:k[] init giN
  Win = tab2array:k(gHann)
  idx:k init (off == 0 ? giN : giN / 2) / ksmps
  if idx >= giN / ksmps then
  idx = 0
  kn:k = 0
  while kn < giN do       // take the window
  kIn[kn] = table:k(read + kn * rate, snd, 0, 0, 1)
  kn += 1
  od
  kSpec:k[] = rfft:k(kIn * Win)
  kMag:k[] = mags(kSpec)
  kPha:k[] init giN / 2 + 1
  kn = 0
  while kn <= giN / 2 do  // new phases, by chance
  kPha[kn] = random:k(-3.14159, 3.14159)
  kn += 1
  od
  kNew:k[] = pol2rect(kMag, kPha)
  kOut = rifft:k(kNew)
  kOut = kOut * Win
  endif
  aout:a init 0
  aout = 0
  kk:k = 0
  while kk < ksmps do
  vaset kOut[idx * ksmps + kk], kk, aout
  kk += 1
  od
  idx += 1
  xout aout
endop

instr 1
  cps:i = p4              // Pitch: 261.63 is the pitch of the recording
  amp:i = p5              // Loudness
  snd:i = p6              // Sound, 1 to 4: cello | voice | drums | saxophone
  slow:k init 20          // How many times slower, 1 to 200
  ktone:k init 6000       // Tone, 200 to 12000
  pos:k init 0
  pos = (pos + ksmps / slow) % ftlen(snd)
  aL:a = Smear(pos, cps / 261.6256, snd, 0)
  aR:a = Smear(pos, cps / 261.6256, snd, giN / 2)
  aL = butterlp(aL, ktone)
  aR = butterlp(aR, ktone)
  env:a = linsegr:a(0, 0.4, 1, 1.5, 0)
  outs (aL * env * amp * 2) * 0.88, (aR * env * amp * 2) * 0.88
endin
</CsInstruments>
<CsScore>
i 1 0  14 261.63 .8 1
i 1 5  9  130.81 .7 1
i 1 15 10 261.63 .8 2
e
</CsScore>
</CsoundSynthesizer>
