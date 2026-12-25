<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-bay-at-night-modern.csd: Bay at Night
// Juan Diaz. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Header

// Globals
zakinit 10, 10
// Global variable for the reverb unit
ga1@global:a init 0
// Tables
// Waveform for the string-pad
wave:i = ftgen(1, 0, 4096, 10, 1, 0.5, 0.33, 0.25, 0.0, 0.1, 0.1, 0.1)
// Senoid required by chorus
sine:i = ftgen(2, 0, 4096, 10, 1)
// Instruments
instr 1                                     // String pad
  // String-pad borrwoed from the piece "Dorian Gray",
  // http://akozar.spymac.net/music/ Modified to fit my needs
  ihz:i = p4
  idb:i = p5 / 127 * 70                     // rescale MIDI velocity to 70db
  pos:i = p6
  amp:i = ampdb(idb)
  // Slow attack and release
  ctrl:k = linseg:k(0, p3 / 4, amp, p3 / 2, 0)
  // Slight chorus effect
  fund:a = oscil:a(ctrl, ihz, 1)            // audio oscillator
  cel1:a = oscil:a(ctrl, ihz - 0.1, 1)      // audio oscillator - flat
  cel2:a = oscil:a(ctrl, ihz + 0.1, 1)      // audio oscillator - sharp
  sig:a = fund + cel1 + cel2
  // Cut-off high frequencies depending on midi-velocity
  // (larger velocity implies more brighter sound)
  sig = butterlp(sig, (p5 - 60) * 40 + 900)
  // Panning
  ppan:i = pos * 1.570796325                // half of PI (radians of 90o angle)
  pleft:i = cos(ppan)                       // half sign "down"
  pright:i = sin(ppan)                      // half sign "up"
  sig1:a = sig * pleft
  sig2:a = sig * pright
  // To the chorus effect, through zak channels 1 and 2
  zawm sig1, 1
  zawm sig2, 2
endin

// effects
// Chorus effect, borrowed from http://www.jlpublishing.com/Csound.htm
// I made some of its parameters accesible trhough score
instr 10                                    // Chorus
  // Read input from zak
  a1:a = zar(1)
  a2:a = zar(2)
  dlyml:i = p4                              // delay in milliseconds
  k1:k = oscili:k(dlyml / p5, 1, 2)
  r1l:a = vdelay3(a1, dlyml / 5 + k1, 900)  // delayed sound 1
  r1r:a = vdelay3(a2, dlyml / 5 + k1, 900)  // delayed sound 1
  k2:k = oscili:k(dlyml / p5, 0.995, 2)
  r2l:a = vdelay3(a1, dlyml / 5 + k2, 700)  // delayed sound 2
  r2r:a = vdelay3(a2, dlyml / 5 + k2, 700)  // delayed sound 2
  k3:k = oscili:k(dlyml / p5, 1.05, 2)
  r3l:a = vdelay3(a1, dlyml / 5 + k3, 700)  // delayed sound 3
  r3r:a = vdelay3(a2, dlyml / 5 + k3, 700)  // delayed sound 3
  k4:k = oscili:k(dlyml / p5, 1, 2)
  r4l:a = vdelay3(a1, dlyml / 5 + k4, 900)  // delayed sound 4
  r4r:a = vdelay3(a2, dlyml / 5 + k4, 900)  // delayed sound 4
  outl:a = (a1 + r1l + r2l + r3l + r4l) * 0.5
  outr:a = (a2 + r1r + r2r + r3r + r4r) * 0.5
  // To the output mixer
  zawm outl, 5
  zawm outr, 6
  // and also to the reverb unit
  ga1 = ga1 + (outl + outr) * 0.5
endin

// Reverb
// 8 delay line FDN reverb, with feedback matrix based upon
// physical modeling scattering junction of 8 lossless waveguides
// of equal characteristic impedance. Based on Julius O. Smith III,
// "A New Approach to Digital Reverberation using Closed Waveguide
// Networks," Proceedings of the International Computer Music
// Conference 1985, p. 47-53 (also available as a seperate
// publication from CCRMA), as well as some more recent papers by
// Smith and others.
// Coded by Sean Costello, October 1999
instr 25                                    // Reverb
  // Note: ga1 is the global input to the reverb.
  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0
  filt5:a init 0
  filt6:a init 0
  filt7:a init 0
  filt8:a init 0
  idel1:i = (2473.000 / sr)
  idel2:i = (2767.000 / sr)
  idel3:i = (3217.000 / sr)
  idel4:i = (3557.000 / sr)
  idel5:i = (3907.000 / sr)
  idel6:i = (4127.000 / sr)
  idel7:i = (2143.000 / sr)
  idel8:i = (1933.000 / sr)

  igain:i = p4                              // gain of reverb. Adjust empirically
  // for desired reverb time. .6 gives
  // a good small "live" room sound, .8
  // a small hall, .9 a large hall,
  // .99 an enormous stone cavern.

  pitchmod:i = p5                           // amount of random pitch modulation
  // for the delay lines. 1 is the "normal"
  // amount, but this may be too high for
  // held pitches such as piano tones.
  // Adjust to taste.

  itone:i = p6                              // Cutoff frequency of lowpass filters
  // in feedback loops of delay lines,
  // in Hz. Lower cutoff frequencies results
  // in a sound with more high-frequency
  // damping.

  // k1-k8 are used to add random pitch modulation to the
  // delay lines. Helps eliminate metallic overtones
  // in the reverb sound.
  k1:k = randi:k(0.001, 3.1, 0.06)
  k2:k = randi:k(0.0011, 3.5, 0.9)
  k3:k = randi:k(0.0017, 1.11, 0.7)
  k4:k = randi:k(0.0006, 3.973, 0.3)
  k5:k = randi:k(0.001, 2.341, 0.63)
  k6:k = randi:k(0.0011, 1.897, 0.7)
  k7:k = randi:k(0.0017, 0.891, 0.9)
  k8:k = randi:k(0.0006, 3.221, 0.44)
  // apj is used to calculate "resultant junction pressure" for
  // the scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. If you wish to
  // add more delay lines, simply add them to the following
  // equation, and replace the .25 by 2/N, where N is the
  // number of delay lines.
  apj:a = 0.25 * (filt1 + filt2 + filt3 + filt4 + filt5 + filt6 + filt7 + filt8)

  dum1:a delayr 1
  adel1:a = deltapi(idel1 + k1 * pitchmod)
  delayw ga1 + apj - filt1

  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * pitchmod)
  delayw ga1 + apj - filt2

  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * pitchmod)
  delayw ga1 + apj - filt3

  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * pitchmod)
  delayw ga1 + apj - filt4

  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * pitchmod)
  delayw ga1 + apj - filt5

  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * pitchmod)
  delayw ga1 + apj - filt6

  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * pitchmod)
  delayw ga1 + apj - filt7

  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * pitchmod)
  delayw ga1 + apj - filt8

  // 1st order lowpass filters in feedback
  // loops of delay lines.
  filt1 = tone(adel1 * igain, itone)
  filt2 = tone(adel2 * igain, itone)
  filt3 = tone(adel3 * igain, itone)
  filt4 = tone(adel4 * igain, itone)
  filt5 = tone(adel5 * igain, itone)
  filt6 = tone(adel6 * igain, itone)
  filt7 = tone(adel7 * igain, itone)
  filt8 = tone(adel8 * igain, itone)

  // The outputs of the delay lines are summed
  // and sent to the stereo outputs. This could
  // easily be modified for a 4 or 8-channel
  // sound system.
  out1:a = (filt1 + filt3 + filt5 + filt7)
  out2:a = (filt2 + filt4 + filt6 + filt8)
  // outs    aout1, aout2
  // To the output mixer
  zawm out1, 5
  zawm out2, 6
  ga1 = 0
endin

// Output mixer
// It applies a bass enhancement, compression and fadeout
// to the whole piece,
instr 30                                    // Mixer
  // Read input from zak
  a1:a = zar(5)
  a2:a = zar(6)
  // Bass enhancement
  al1:a = butterlp(a1, 100)
  al2:a = butterlp(a2, 100)
  a1 = al1 * 1.5 + a1
  a2 = al2 * 1.5 + a2

  // Global amplitude shape
  // It applies a gain of p4 to the whole piece, and creates a
  // fadeout the last p5 seconds
  env:k = linseg:k(p4, p3 - p5, p4, p5, 0)
  a1 = a1 * env
  a2 = a2 * env

  // Compression
  a1 = dam(a1, 5000, 0.5, 1, 0.2, 0.1)
  a2 = dam(a2, 5000, 0.5, 1, 0.2, 0.1)

  outs a1 / 8623, a2 / 8623
  zacl 0, 10
endin
</CsInstruments>
<CsScore>
i 10 0 36 10  30
i 25 0 40 .98 .8 20000
i 30 0 36 2   30
// I-block #1 (i1):
i 1 12.809 12.813 87.30706 67.593 0.11
i 1 25.888 13.128 87.30706 61.973 0.15
i 1 38.844 1.156  87.30706 69.394 0.05

// I-block #2 (i1):
i 1 14.146 12.595 110.00000 89.328 0.88
i 1 34.530 5.47   110.00000 89.550 0.96

// I-block #3 (i1):
i 1 36.377 8.225 130.81279 60.219 0.10

// I-block #4 (i1):
i 1 13.788 8.339 164.81378 68.937 0.97
i 1 26.843 8.972 164.81378 82.618 0.18

// I-block #5 (i1):
i 1 17.721 8.959 174.61412 84.578 1.00
i 1 34.008 8.860 174.61412 76.845 0.06

// I-block #6 (i1):
i 1 13.680 8.347 329.62756 73.069 0.28
i 1 25.425 8.185 329.62756 74.452 0.08
i 1 36.356 8.881 329.62756 74.260 0.82

// I-block #7 (i1):
i 1 20.075 8.724 440.00000 81.854 0.00
i 1 39.389 1     440.00000 66.172 0.91

// I-block #8 (i1):
i 1 9.383  6.129 493.88330 81.448 0.46
i 1 18.176 6.134 493.88330 61.360 0.06
i 1 27.670 6.411 493.88330 68.693 0.10

// I-block #9 (i1):
i 1 18.296 6.511 523.25116 66.236 0.04
i 1 27.983 6.134 523.25116 82.856 1.00

// I-block #10 (i1):
i 1 27.134 4.073 587.32953 60.772 0.20

// I-block #11 (i1):
i 1 21.177 6.568 659.25513 63.846 0.99

// I-block #12 (i1):
i 1 34.712 6.437 277.18262 78.029 0.83

e
</CsScore>
</CsoundSynthesizer>
