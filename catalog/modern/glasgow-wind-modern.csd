<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-wind-modern.csd: Wind from a Feedback Loop
// Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Centre for Music Technology - Glasgow University
// Software Synthesis and Composition Systems
// Tutor: Dr Miranda
// Student Name: Mark Newton
// Instrument: wind.orc
grvb@global:a init 0

instr 1
  new:a init p4
  chaos:k = linseg:k(3.95, p3 * 0.5, 4, p3 * 0.5, 3.95) // envelope for coefficient of recursive equation
  kpan:k = randi:k(1, 0.5, p4)              // random panning value for sound
  amp:k = linseg:k(0, p3 * 0.3, 1, p3 * 0.15, 0.7, p3 * 0.25, 1, p3 * 0.3, 0) // amplitude envelope
setup:
  del:a delayr p4                           // create delay line of length p4 with output=adel
  delayw new                                // write the value anew into the delay line
  timout 0, p4, setup                       // fill delay line with the value of p4
  new = chaos * del * (1 - del)             // apply recursive equation to output of delay
  // line and put result into delay line
  a1:a = oscil:a(0.229 * amp, new * p5, 1)  // oscillator with frequency dependent on result ;of recursive equation
  a2:a = tone(a1, 5000)                     // low-pass filter output of oscillator twice to
  a3:a = tone(a2, 7000)                     // get a good cut-off slope
  a4:a = balance(a3, a1)                    // normalize power of low-pass filtered sound
  outs1 a4 * kpan                           // output a fraction of A4 to the left channel
  outs2 a4 * (1 - kpan)                     // output the rest of A4 to the right channel
  grvb = grvb + a4 * 0.25                   // send a quarter of A4 to the reverb unit
endin

instr 2                                     // reverb unit
  kpan:k = randi:k(1, 0.4)                  // random panning value for reverberant sound
  ar:a = reverb(grvb, 1)                    // create reverb sound ar
  outs1 ar * kpan                           // output a fraction of ar to the left channel
  outs2 ar * (1 - kpan)                     // output the rest of ar to the right channel
  grvb = 0                                  // clear variable
endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: MARK NEWTON
// SCORE FOR: WIND.ORC
// pfields:
// p4 = iteration time in seconds
// p5 = frequency
i 1 0    2.8 0.003 1080
i 1 0.96 4.5 0.004 880
i 1 2.04 2.3 0.002 880
i 1 5.1  2.3 0.002 680
i 1 5.33 2.8 0.003 680
i 1 6.14 2.3 0.004 880
i 1 7.6  4.5 0.002 1080
i 2 0    13
e
</CsScore>
</CsoundSynthesizer>
