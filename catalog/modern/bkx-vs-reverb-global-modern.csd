<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-reverb-global-modern.csd: Virtual Sound: A Global Reverb
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// reverb2.orc

grev@global:a init 0

instr 1
  frq:i = cpspch(p5)
  amp:i = ampdb(p4)
  env:k = linseg:k(0, 0.01, amp, 0.1, 0, p3 - 0.11, 0)  // envelope
  a1:a = oscili:a(env, frq, 1)                          // signal to be reverberated
  grev = grev + a1                                      // turn audio var to global var
  outall a1 / 32768                                     // output (only direct sound)
endin

instr 99
  rev:a = reverb(grev, 3)
  outall rev / 32768                                    // output (only reverb sound)
  grev = 0                                              // clear garev, to avoid accumulation
endin
</CsInstruments>
<CsScore>
// reverb2.sco
i 1  0 1  80 8
i 1  + .  .  8.04
i 1  + .  .  8.07
i 1  + .  .  9
i 99 0 10
</CsScore>
</CsoundSynthesizer>
