<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-limit-modern.csd: Virtual Sound: Clip and Restore
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5, .4, .3, .2, .1)

// limit.orc

instr 1
  frq:i = cpspch(p5)
  amp:i = ampdb(p4)
  env:k = linseg:k(0, 0.01, amp, p3 - 0.01, 0)  // generate a triangle envelope...
  a1:a = oscil:a(env, frq, 1)                   // ...and apply it to some periodic signal
  krms:k = rms(a1)                              // get the rms power of that signal...
  a2:a = limit:a(a1, -p6, p6)                   // ...and limit it between -p6 and +p6
  a3:a = gain(a2, krms)                         // scale the result... ;...to match the initial amplitude level
  outall a3 / 32768
endin
</CsInstruments>
<CsScore>
// limit.sco
//instr act dur dB pch limit
i 1     0   .9  90 8   30000
i 1     1   .   .  .   20000
i 1     2   .   .  .   10000
i 1     3   .   .  .   5000
i 1     4   .   .  .   1000
</CsScore>
</CsoundSynthesizer>
