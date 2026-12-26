<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-delay-modes-modern.csd: Simple, Ping-Pong or Reversed
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

instr 1
  ktime:k = 0.4                       // Time: Time, 0.001 to 10
  cutoff:k init 20000                 // Cutoff, 20 to 20000
  feedback:k init 0.5                 // Time: Feedback, 0 to 1
  mix:k init 0.5                      // Mix: Mix, 0 to 1
  level:k init 0.7                    // Mix: Level, 0 to 1
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  porttime:k = linseg:k(0, 0.01, 0.03) // create a variable that will be used for portamento time
  ktime = portk(ktime, porttime)      // portamento smoothing of delat time
  atime:a = interp(ktime)             // interpolated a-rate version of delay time
  type:k init 1                       // Time: Type, 1 to 2: Ping Pong | Stereo
  if type == 1 then
  L_OS:a = vdelay(sigL, (atime * 1000) / 2, (10 * 1000) / 2) // delayed offset of left channel (first 'ping')
  // left channel
  buf:a delayr 10                     // establish delay buffer
  DelL:a = deltapi(atime)             // tap buffer
  DelL = tone(DelL, cutoff)           // lowpass filter delay tap
  delayw L_OS + (DelL * feedback)     // write input audio into buffer
  // right channel
  buf delayr 10                       // establish delay buffer
  DelR:a = deltapi(atime)             // tap buffer
  DelR = tone(DelR, cutoff)           // lowpass filter delay tap
  delayw sigR + (DelR * feedback)     // write input audio into buffer
  mixL:a = ntrpol:a(sigL, DelL + L_OS, mix) // mix dry and wet signals (left channel)
  mixR:a = ntrpol:a(sigR, DelR, mix)  // mix dry and wet signals (right channel)
  elseif type == 2 then
  // left channel
  buf delayr 10                       // establish delay buffer
  DelL = deltapi(atime)               // tap buffer
  DelL = tone(DelL, cutoff)           // lowpass filter delay tap
  delayw sigL + (DelL * feedback)     // write input audio into buffer
  // right channel
  buf delayr 10                       // establish delay buffer
  DelR = deltapi(atime)               // tap buffer
  DelR = tone(DelR, cutoff)           // lowpass filter delay tap
  delayw sigR + (DelR * feedback)     // write input audio into buffer
  mixL = ntrpol:a(sigL, DelL, mix)    // mix dry and wet signals (left channel)
  mixR = ntrpol:a(sigR, DelR, mix)    // mix dry and wet signals (right channel)
  endif
  outs mixL * level, mixR * level     // ping pong delay outputs are sent out
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
