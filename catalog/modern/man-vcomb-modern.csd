<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vcomb-modern.csd: Comb That Moves
// Jonathan Murphy, Charles Gran. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Example by Jonathan Murphy and Charles Gran 2007

// new, and important. Make sure that midi note events are only
// received by instruments that actually need them.

// turn default midi routing off

// route note events on channel 1 to instr 1

// Define your midi controllers

// Initialize MIDI controllers

gosc@global:a init 0

// Define an opcode to "smooth" the MIDI controller signal
opcode smooth(kin:k):k
  kport:k = linseg:k(0, 0.0001, 0.01, 1, 0.01)
  kin = portk(kin, kport)
  xout kin
endop

instr 1
  // Generate a sine wave at the frequency of the MIDI note that triggered the intrument
  fqc:i = cpsmidinn(p4)
  amp:i = 0.885 * p5 / 127
  env:a = linenr:a(amp, 0.01, 0.1, 0.01)  // envelope
  a1:a = oscil:a(env, fqc, 1)
  // All sound goes to the global variable gaosc
  gosc = gosc + a1
endin

instr 198                                 // echo
  cmbsnd:k init 0.5                       // controller 21, 0 to 1
  time:k init 3.005                       // controller 22, 0.01 to 6
  loop:k init 0.505                       // controller 23, 0.01 to 1
  // Receive MIDI controller values and then smooth them
  cmbsnd = smooth(cmbsnd)
  time = smooth(time)
  loop = smooth(loop)
  maxlpt:i = 1                            // max loop time
  // Create a variable reverberation (delay) of the gaosc signal
  acomb:a = vcomb(gosc, time, loop, maxlpt, 1)
  aout:a = (acomb * cmbsnd) + gosc * (1 - cmbsnd)
  outs aout, aout
  gosc = 0
endin
</CsInstruments>
<CsScore>
i 198 0 14

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
