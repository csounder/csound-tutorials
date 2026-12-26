<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-pvshift-modern.csd: Frequency Shift in the Spectrum
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// Iain McCurdy
// http://iainmccurdy.org/csound.html
// Frequency shifting effect using pvshift opcode.

opcode pvshift_module(ain:a, shift:k, lowest:k, feedback:k, kmix:k, lev:k, iFFT:i):a
  f_FB:f = pvsinit(iFFT, iFFT / 4, iFFT, 1, 0) // initialise feedback fsig
  f_anal:f = pvsanal(ain, iFFT, iFFT / 4, iFFT, 1) // analyse audio input signal and output an fsig
  f_mix:f = pvsmix(f_anal, f_FB)             // mix audio input with feedback signal
  f_shift:f = pvshift(f_mix, shift, lowest)  // shift frequencies
  f_FB = pvsgain(f_shift, feedback)          // create feedback f-signal for next pass
  aout:a = pvsynth(f_shift)                  // resynthesize the f-signal as an audio signal
  amix:a = ntrpol:a(ain, aout, kmix)         // create dry/wet mix
  xout amix * lev
endop

instr 1
  inL:a = diskin2:a("fox.wav", 1, 0, 1)      // the live input
  inR:a = inL

  // for testing
  // gicos    ftgen    0,0,131072,11,1            ; test tone
  // ainL    gbuzz    0.1,330,80,1,0.7,gicos    ; test tone
  // ainR    =        ainL
  // ainL,ainR    diskin2    "SynthPad.wav",1,0,1

  coarse:k init 0                            // Coarse, -4000 to 4000
  fine:k init 1                              // Multiplier, -1 to 1
  porttime:k = linseg:k(0, 0.001, 0.2)
  shift:k = lineto(coarse * fine, porttime)  // ultimate freq. shift is sum of coarse and fine controls
  lowest:k init 20                           // Lowest, 20 to 20000
  kFB:k init 0                               // Feedback, 0 to 1
  mix:k init 1                               // Mix, 0 to 1
  lev:k init 0.5                             // Level, 0 to 1

  // set FFT attributes
  kFFT:k init 4                              // FFT, 1 to 7: 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192

  if changed:k(kFFT) == 1 then
  reinit update
  endif
update:
  outL:a = pvshift_module(inL, shift, lowest, kFB, mix, lev, 2^(i(kFFT) + 6))
  outR:a = pvshift_module(inR, shift, lowest, kFB, mix, lev, 2^(i(kFFT) + 6))
  rireturn
  outs outL, outR
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
