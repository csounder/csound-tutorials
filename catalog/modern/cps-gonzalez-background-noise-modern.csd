<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-gonzalez-background-noise-modern.csd: Moody Background Noise
// Alejandro Gonzalez. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // simple sine wave
Tab2@global:i = ftgen(2, 0, 8192, 10, 1)
Tab3@global:i = ftgen(3, 0, 0, -1, "backgroundNoise1.wav", 0, 4, 0)
Tab5@global:i = ftgen(5, 0, 512, 20, 2)  // Hanning window

// sr = 44100
// kr = 441

// global variables section

grvbL@global:a init 0
grvbR@global:a init 0
gdly@global:a init 0
gdly2@global:a init 0

turnon 200
turnon 201
turnon 202

// bells
instr 1999  // the end
  event_i "e", 0, 140
endin

instr 102
  randL:i = random:i(0, 1)
  randR:i = 1 - randL
  amp:k = p4
  freq:k = p5
  kc1:k = p6
  kc2:k = p7
  vdepth:k = p12
  vrate:k = p13
  env:k = linseg:k(0, p9, 0.3, p10, 0.3, p11, 0)
  bell:a = fmbell(amp, freq, kc1, kc2, vdepth, vrate, 1, 1, 1, 1, 1, p8)
  aclip:a = clip(bell, 0, 0dbfs)
  outs (aclip * randL) * 0.4, (aclip * randR) * 0.4
  vincr gdly, aclip
  vincr grvbL, aclip * 0.3
  vincr grvbR, aclip * 0.3
endin

// bells II
instr 103
  randL:i = random:i(0, 1)
  randR:i = 1 - randL
  amp:k = p4
  freq:k = p5
  kc1:k = p6
  kc2:k = p7
  vdepth:k = 0.04
  vrate:k = 4
  env:k = linseg:k(0, p9, 0.3, p10, 0.3, p11, 0)
  bell:a = fmbell(amp, freq, kc1, kc2, vdepth, vrate, 1, 1, 1, 1, 1, p8)
  aclip:a = clip(bell, 0, 0dbfs)
  outs (aclip * randL) * 0.4, (aclip * randR) * 0.4
  vincr gdly2, aclip
  vincr grvbL, aclip * 0.3
  vincr grvbR, aclip * 0.3
endin

// noise
instr 104
  amp:k = p4
  cutoff:k = 500
  env:k = linseg:k(0, p5, 1, p6, 0.5, p7, 0)
  anoise:a = noise(env, 0.7)
  filt:a = moogladder(anoise, cutoff, 0.7)
  aclip:a = clip(filt, 0, 0dbfs)
  outs aclip * 0.4, aclip * 0.4
  vincr grvbL, aclip
  vincr grvbR, aclip
endin

// ambiance
instr 105
  // I borrowed this instrument from Sean Costello's 'line'

  ifn:i = p6
  length:i = ftlen(ifn)
  sampfreq:i = p4 * (sr / length)
  amp:i = p5 * 32000
  env:k = linseg:k(0, 0.05, 1, p3 - 0.11, 1, 0.1, 0)
  sig:a = oscili:a(env, sampfreq, ifn)
  kq1:k = expseg:k(0.01, 40, 1, p3, 0.01)
  kq:k = kq1 * 500
  freq:k = linseg:k(0, 40, 2000 * p4, p3 - 2, 300, p3, 0)
  filt:a = reson(sig, freq, kq, 1)
  adelay1:a = delay(filt, 0.6)
  freq2:k = linseg:k(3000 * p4, 40, 0, p3 - 2, 2500 * p4, p3, 0)
  filt2:a = reson(sig, freq2, kq, 1)
  delay2:a = delay(filt2, 0.6)
  left:a = (filt + delay2) * 2
  right:a = (filt2 + adelay1) * 2
  clipL:a = clip(left, 0, 0dbfs)
  clipR:a = clip(right, 0, 0dbfs)
  outs clipR * 0.4, clipL * 0.4
  vincr grvbR, clipL
  vincr grvbL, clipR
  vincr grvbR, clipL
  vincr grvbR, clipR
endin

// effects section

// reverb
instr 200
  denorm grvbL
  denorm grvbR
  rvbL:a, rvbR:a reverbsc grvbL * 0.8, grvbR * 0.8, 0.9, 1500, sr
  clipL:a = clip(rvbL, 0, 0dbfs)
  clipR:a = clip(rvbR, 0, 0dbfs)
  outs clipL * 0.4, clipR * 0.4
  clear grvbL
  clear grvbR
endin

// delay
instr 201
  denorm gdly
  res:a init 
  imax:i = 10000
  del:i = 2000
  res = vdelay(gdly + (res * 0.7), del, imax)
  outs res * 0.4, res * 0.4
  clear gdly
endin

// delay II
instr 202
  denorm gdly2
  res:a init 
  imax:i = 10000
  del:i = 600
  res = vdelay(gdly2 + (res * 0.7), del, imax)
  outs res * 0.4, res * 0.4
  clear gdly2
endin
</CsInstruments>
<CsScore>
i 1999 0 140  // stops after 140 seconds

// BELLS

i 102 10 10 .2 587 1 3 12 .01 5 5 0.05 6
i 102 20 10 .2 293 1 3 12 .01 5 5 0.05 6
i 102 28 10 .1 587 1 3 12 .01 5 5 0.05 6
i 102 34 10 .3 440 1 3 12 .01 5 5 0.05 6
i 102 39 10 .2 293 1 3 12 .01 5 5 0.05 6
i 102 48 10 .2 329 1 3 12 .01 5 5 0.05 6
i 102 51 10 .2 587 1 3 12 .01 5 5 0.05 6

i 102 60 10 .2 293 1 3 12 .01 5 5 0.05 6
i 102 63 10 .1 880 1 3 12 .01 5 5 0.05 6
i 102 67 10 .1 650 1 3 12 .01 5 5 0.05 6
i 102 70 10 .1 392 1 3 12 .01 5 5 0.05 6

i 102 79 10 .2 587 1 3 12 .01 5 5 0.05 6
i 102 83 10 .1 880 1 3 12 .01 5 5 0.05 6
i 102 87 10 .3 650 1 3 12 .01 5 5 <    <
i 102 90 10 .2 392 1 3 12 .01 5 5 .    .

i 102 102 10 .2 293 1 3 12 .01 5 5 .   .
i 102 107 10 .1 880 1 3 12 .01 5 5 .   .
i 102 111 10 .1 650 1 3 12 .01 5 5 .   .
i 102 115 10 .1 392 1 3 12 .01 5 5 0.4 10

// BELLS II

i 102 61 6  .2 440 1 3 12 .01 5 5
i 102 65 10 .1 392 1 3 12 .01 5 5
i 102 69 10 .1 293 1 3 12 .01 5 5
i 102 70 10 .1 440 1 3 12 .01 5 5

i 102 80 10 .2 587 1 3 12 .01 5 5
i 102 81 10 .1 440 1 3 12 .01 5 5
i 102 85 10 .3 293 1 3 12 .01 5 5
i 102 92 10 .2 392 1 3 12 .01 5 5

i 102 105 10 .2 880 1 3 12 .01 5 5
i 102 109 10 .1 392 1 3 12 .01 5 5
i 102 112 10 .1 293 1 3 12 .01 5 5
i 102 116 10 .1 440 1 3 12 .01 5 5

// NOISE

i 104 0  40 .2 8 27 5
i 104 85 30 .1 6 17 7

// AMBIANCE

i 105 94 40 1 .2 3
</CsScore>
</CsoundSynthesizer>
