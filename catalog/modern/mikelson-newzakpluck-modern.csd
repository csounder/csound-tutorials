<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newzakpluck-modern.csd: Plucked String with zak
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// mikelson ORC
zakinit 50, 50               // Initialize the zak system

instr 1                      // Instrument 1 is for the impulse

  ioutch:i = p4              // Zak channel number

  arnd:a = rand:a(1)         // Generate a noise signal
  zaw arnd, ioutch           // Ouput to the zak channel

endin

instr 2                      // Instrument 2 implements feedback loop

  amp:i = p4                 // Amplitude
  time:i = 1 / cpspch(p5)    // Convert pitch to time
  iinch:i = p6               // Input channel

  flt:a init 0               // Initially filtered signal is zero

  sig:a = zar(iinch)         // Read the zak channel

  del:a = delay(sig + flt, time) // Mix the filtered signal with the original and delay
  alp:a = butterlp(del, 5000) // Lowpass filter
  flt = butterhp(alp, 20)    // High pass filter

  outs flt * amp, flt * amp  // Amplify and output

endin
</CsInstruments>
<CsScore>
// SCO
//  Sta Dur OutCh
i 1 0   .02 1  // Generate an impulse

//  Sta Dur Amp Fqc  InCh
i 2 0   1   .61 7.00 1  // Do the pluck
</CsScore>
</CsoundSynthesizer>
