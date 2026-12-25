<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-reverb-inside-modern.csd: Virtual Sound: Why the Reverb Stops
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// reverb1.orc

instr 1
  frq:i = cpspch(p5)
  amp:i = ampdb(p4)
  env:k = linseg:k(0, 0.01, amp, 0.1, 0, p3 - 0.11, 0)  // triangle envelope
  a1:a = oscili:a(env, frq, 1)                          // direct sound
  ar:a = reverb(a1, 3)                                  // 3 seconds reverberation time
  outall (a1 + ar) / 32768                              // direct + reverb sound
endin
</CsInstruments>
<CsScore>
// reverb1.sco
i 1 0 1 80 8
i 1 + . .  8.04
i 1 + . .  8.07
i 1 + . .  9
</CsScore>
</CsoundSynthesizer>
