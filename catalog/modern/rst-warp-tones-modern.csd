<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-warp-tones-modern.csd: rst-warp-tones
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Warp Tones: stretch a sound in the time domain, and keep its pitch
// made for this library by Dr.B & Dr.C, December 2026
// No spectrum is used. The sound is cut into short overlapping pieces, and each new
// piece may move a little, until its wave fits the one before (WSOLA, Verhelst and Roelands, 1993).

seed 0
gSnd1@global:i = ftgen(1, 0, 0, 1, "celloop1.wav", 0, 0, 1)
gSnd2@global:i = ftgen(2, 0, 0, 1, "hamlet.aif", 0, 0, 1)
gSnd3@global:i = ftgen(3, 0, 0, 1, "mu_oboeScale.aif", 0, 0, 1)
gHann@global:i = ftgen(0, 0, 4096, 20, 2)

instr 1
  cps:i = p4         // Pitch: 261.63 is the pitch of the recording
  amp:i = p5         // Loudness
  snd:i = p6         // Sound, 1 to 3: cello | voice | oboe
  speed:k init 0.4   // Speed of time, 0 to 2
  klen:k init 0.06   // Length of a piece in seconds, .02 to .2
  fit:k init 1       // Look for the best fit, 0 to 1: no | yes
  rate:i = cps / 261.6256
  ilen:i = ftlen(snd)
  pos:k init 0       // where we should be
  last:k init 0      // where the last piece would go on by itself
  env:k = linsegr:k(0, 0.01, 1, 0.15, 0)
  wait:k init 0
  if wait <= 0 then
  hop:k = int(klen * 0.5 * kr) * ksmps // from piece to piece: half a length, in samples
  wait = hop
  best:k = 0
  if fit > 0.5 then  // try 81 places near by, and compare 48 samples each
  kmax:k = -1e9
  try:k = -400
  while try <= 400 do
  ksum:k = 0
  kn:k = 0
  while kn < 48 do
  ksum += table:k(last + kn * 11, snd, 0, 0, 1) * table:k(pos + try + kn * 11, snd, 0, 0, 1)
  kn += 1
  od
  if ksum > kmax then
  kmax = ksum
  best = try
  endif
  try += 10
  od
  mid:k = best       // then look again, sample by sample
  try = mid - 9
  while try <= mid + 9 do
  ksum = 0
  kn = 0
  while kn < 48 do
  ksum += table:k(last + kn * 11, snd, 0, 0, 1) * table:k(pos + try + kn * 11, snd, 0, 0, 1)
  kn += 1
  od
  if ksum > kmax then
  kmax = ksum
  best = try
  endif
  try += 1
  od
  endif
  kat:k = (pos + best + ilen) % ilen
  event "i", 2, 0, 2 * hop / sr, kat, rate, amp * env, snd
  last = kat + hop * rate
  endif
  wait -= ksmps
  pos = (pos + speed * ksmps) % ilen
endin

instr 2              // one piece
  aphs:a = line:a(p4, p3, p4 + p3 * p5 * sr)
  sig:a = table3:a(aphs, p7, 0, 0, 1)
  win:a = poscil:a(1, 1 / p3, gHann)
  sig *= win * p6
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0    6 261.63 .7 1
i 1 6.2  5 196    .7 1
i 1 11.4 6 261.63 .8 2
i 1 17.6 5 392    .6 3
e
</CsScore>
</CsoundSynthesizer>
