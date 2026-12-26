<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-phaser-lfo-modern.csd: Phaser with an LFO
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)
// http://iainmccurdy.org/csound.html

opcode Phaser, a, akkkKki
  ain:a, rate:k, depth:k, freq:k, stages:k, fback:k, shape:i xin // read in input arguments
  if shape=1 then
  klfo:k = lfo:k(depth * 0.5, rate, 1)                    // LFO for the phaser (triangular shape)
  elseif shape=2 then
  klfo = lfo:k(depth * 0.5, rate, 0)                      // LFO for the phaser (sine shape)
  elseif shape=3 then
  klfo = lfo:k(depth * 0.5, rate, 2)                      // LFO for the phaser (square shape)
  elseif shape=4 then
  klfo = lfo:k(depth * 0.5, rate, 4)                      // LFO for the phaser (sawtooth)
  elseif shape=5 then
  klfo = lfo:k(depth * 0.5, rate, 5)                      // LFO for the phaser (sawtooth)
  elseif shape=6 then
  klfo = randomi:k(-depth * 0.5, depth * 0.5, rate * 8)   // LFO for the phaser (randomi shape)
  klfo = portk(klfo, 1 / (rate * 8))                      // smooth changes of direction
  elseif shape=7 then
  klfo = randomh:k(-depth * 0.5, depth * 0.5, rate)       // LFO for the phaser (randomh shape)
  endif
  aout:a = phaser1(ain, cpsoct((klfo + (depth * 0.5) + freq)), stages, fback) // PHASER1 is applied to the input audio
  xout aout                                               // send audio back to caller instrument
endop

opcode PhaserSt, aa, aakkkKki
  inL:a, inR:a, rate:k, depth:k, freq:k, stages:k, fback:k, shape:i xin // read in input arguments
  if shape=1 then
  klfo:k = lfo:k(depth * 0.5, rate, 1)                    // LFO for the phaser (triangular shape)
  elseif shape=2 then
  klfo = lfo:k(depth * 0.5, rate, 0)                      // LFO for the phaser (sine shape)
  elseif shape=3 then
  klfo = lfo:k(depth * 0.5, rate, 2)                      // LFO for the phaser (square shape)
  elseif shape=4 then
  klfo = lfo:k(depth * 0.5, rate, 4)                      // LFO for the phaser (sawtooth)
  elseif shape=5 then
  klfo = lfo:k(depth * 0.5, rate, 5)                      // LFO for the phaser (sawtooth)
  elseif shape=6 then
  klfo = randomi:k(-depth * 0.5, depth * 0.5, rate * 8)   // LFO for the phaser (randomi shape)
  klfo = portk(klfo, 1 / (rate * 8))                      // smooth changes of direction
  elseif shape=7 then
  klfo = randomh:k(-depth * 0.5, depth * 0.5, rate)       // LFO for the phaser (randomh shape)
  endif
  outL:a = phaser1(inL, cpsoct((klfo + (depth * 0.5) + freq)), stages, fback) // PHASER1 is applied to the input audio
  outR:a = phaser1(inR, cpsoct((klfo + (depth * 0.5) + freq)), stages, fback) // PHASER1 is applied to the input audio
  xout outL, outR                                         // send audio back to caller instrument
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)
  rate:k init 0.5                                         // Rate, 0 to 14
  depth:k init 0.5                                        // Depth, 0 to 1
  freq:k init 0.4                                         // Frequency, 0 to 1
  fback:k init 0.4                                        // Feedback, 0 to 1
  stages:k init 8                                         // Stages, 1 to 64
  level:k init 1                                          // Level, 0 to 1
  mix:k init 0.5                                          // Mix, 0 to 1
  shape:k init 1                                          // Shape, 1 to 7: Triangle | Sine | Square | Saw | Saw | Rand.Int | Rand.S&H

  // input
  input:k init 1                                          // Input, 1 to 3: Live | Tone | Noise
  if input=1 then
  a1:a = diskin2:a("fox.wav", 1, 0, 1)                    // the live input
  a2:a = a1
  elseif input=2 then
  a1 = vco2(0.1, 200)
  a2 = a1
  else
  a1 = pinkish(0.1)
  a2 = pinkish(0.1)
  endif

  trig:k = changed(shape, stages)                         // reinitialise for i-rate parms
  if trig=1 then
  reinit RESTART_PHASER
  endif
RESTART_PHASER:
  // aPhs1  Phaser  a1,krate,kdepth*8,(kfreq*5)+6,kstages,kfback*0.9,i(kshape) ; call UDO
  // aPhs2  Phaser  a2,krate,kdepth*8,(kfreq*5)+6,kstages,kfback*0.9,i(kshape)
  Phs1:a, Phs2:a PhaserSt a1, a2, rate, depth * 8, (freq * 5) + 6, stages, fback * 0.9, i(shape) // use stereo version to ensure lfo sync for random lfos

  rireturn
  a1 = ntrpol:a(a1, Phs1, mix)                            // wet/dry mix
  a2 = ntrpol:a(a2, Phs2, mix)
  outs a1 * level, a2 * level
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
