<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-ks2-modern.csd: Karplus-Strong for Metal
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32769, 10, 1)  // sine wave

// ks2.orc

instr 1
  // Low level implementation
  // of the classic Karplus-Strong algorithm
  // fixed pitches : no vibratos or glissandi !
  // implemented by Josep M Comajuncosas / Aug«98
  // This instrument is highly inharmonic
  // due to the 9 allpass stages in the feedback loop

  ipluck:i = p5                    // pluck position ( 0 to 1 )
  freq:i = cpspch(p4)
  dlts:i = int(kr / freq - 0.5) - 4 // set waveguide length (an integer number of >samples)
  // substract 4 - the delay induced by the 8 cascaded allpass
  idlt:i = dlts / kr               // convert so seconds
  kdlt:k init dlts                 // counter for string initialisation

  rems:i = kr / freq - dlts + 0.5  // remaining time in fractions of a sample
  // set phase delay induced by the fir lowpass filter
  // and the fractional delay in the waveguide

  iph:i = (1 - rems) / (1 + rems)  // allpass filter parameter
  // APPROXIMATION VALID AT LOW FREQUENCIES RELATIVE TO sr

  wgout:a init 0

  if kdlt < 0 goto resume

initialise:

  anoise:a = trirand:a(0.916)
  // fill the buffer with random numbers

  anoise = butterlp(anoise, p6, 1)
  // smooth a bit the noise burst
  // harmonic richness grows with volume
  // final volume determined by the filter gain

  acomb:a = delay(anoise, ipluck / idlt)
  noize:a = anoise - acomb
  // implement pluck point as a fir comb filter

resume:

  areturn:a delayr idlt
  input:a = noize + areturn

  lpf:a = filter2:a(input, 2, 0, 0.5, 0.5)
  // lowpass filter to simulate energy losses
  // could be variable to allow damping control

  wgout = filter2:a(lpf, 2, 1, iph, 1, iph)
  // allpass filter to fine tune the instrument

  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  wgout = filter2:a(wgout, 2, 1, 0.333, 1, 0.333)
  // bank of 8 allpass filters for extra inharmonicity
  // each stage delays ~.5 samples the base period
  // note: it should sound more inharmonic... were«s the bug?

  delayw wgout

  outall wgout

  kdlt = kdlt - 1
  noize = 0                        // supress last impulse when waveguide is loaded
  // tricky but easy...

endin
</CsInstruments>
<CsScore>
// ks.sco

// an awful tune... enjoy it!
// pch
// pluck
// fco & amp
// Josep M Comajuncosas / Aug«98

t 0 180

i 1 0 1 7.00 .1 1000
i 1 + . .    <  <
i 1 . . 7.02 <  <
i 1 . . 7.04 <  <
i 1 . . 7.00 .4 3000
i 1 . . 7.04 <  <
i 1 . . 7.02 .2 1000

i 1 . . 6.07 .8 6000
i 1 . . 7.00 .1 1500
i 1 . . .    <  <
i 1 . . 7.02 <  <
i 1 . . 7.04 <  <
i 1 . 2 7.00 .4 4000
i 1 . 1 6.11 .3 3000

i 1 . . 6.07 .8 6000
i 1 . . 7.00 .1 2000
i 1 . . .    <  <
i 1 . . 7.02 <  <
i 1 . . 7.04 <  <
i 1 . . 7.05 .9 8000
i 1 . . 7.04 .6 <
i 1 . . 7.02 .4 <
i 1 . . 7.00 .2 <
i 1 . . 6.11 .1 7000

i 1 . . 6.07 .8 17000
i 1 . . 6.09 .9 17000
i 1 . . 6.11 .9 17000
i 1 . 2 7.00 .5 17000
i 1 . 6 7.00 .9 19000
e
</CsScore>
</CsoundSynthesizer>
