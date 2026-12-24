<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-whistling-modern.csd: The Computer Whistles to Itself
// Chuck Bermingham. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Here's a little piece where the computer whistles to itself (precisely...)
// by Chuck Bermingham
instr 1                                     // Whistle to yourself....
  // The instrument gets a new note whenever the amplitude envelope crosses zero.
  // p4 is envelope maximum
  // p5 is base frequency
  // p6 is rate of change for amplitute envelope
  // p6/15 is rate of change for frequency
  kc:k = rtclock:k()                        // for random number seed
  ic:i = i(kc)
  kswitch:k init 1                          // Makes sure frequency changes only 1 time per crossing
  ampenv:k = randi:k(1, p6)                 // Amplitute envelope
  dclick:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  freqr:k = randi:k(30, p6 / 15, ic)        // Random frequency

  if ((ampenv < 0) && (kswitch == 1)) then  // Envelope crossed from + to -
  kswitch = -1                              // Make sure change only happens once/crossing
  freq:k = int(freqr) * p5                  // Frequency is harmonic of base note
  elseif ((ampenv > 0) && (kswitch == -1)) then // Envelope crossed from - to +
  kswitch = 1
  freq = int(freqr) * p5
  endif
  a1:a = oscil:a(ampenv * p4 * dclick, freq, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// Function 1 uses the GEN10 subroutine to compute a sine wave

i 1 0  36 .854 100 5
i 1 30 36 .854 75  1
e
</CsScore>
</CsoundSynthesizer>
