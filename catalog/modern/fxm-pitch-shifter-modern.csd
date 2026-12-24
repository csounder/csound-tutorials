<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-pitch-shifter-modern.csd: A Pitch Shifter from Two Delays
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 2048, 20, 3)

opcode PitchShifter(sig:a, kpitch:k, fdb:k, del:k, win:i):a
  setksmps 1                            // kr=sr
  delrate:k = (kpitch - 1) / del
  vdel:a = phasor:a(-delrate)           // 1 to 0
  vdel2:a = phasor:a(-delrate, 0.5)     // 1/2 buffer offset
  fade:a = tablei:a(vdel, win, 1, 0, 1) // crossfade windows
  fade2:a = tablei:a(vdel2, win, 1, 0, 1)
  dump:a delayr 1
  tap1:a = deltapi(vdel * del)          // variable delay taps
  tap2:a = deltapi(vdel2 * del)
  mix:a = tap1 * fade + tap2 * fade2    // fade in/out the delay taps
  delayw sig + mix * fdb                // in+feedback signals
  xout mix
endop

instr 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  k1:k, ka:k ptrack a1, 1024
  if k1 < 100 then
  k1 = 100
  endif
  k1 = 1 / (k1 * 0.5)
  k1 = port(k1, 0.01, 1 / 6)
  a2:a = PitchShifter(a1, 1.5, 0, k1, 3)

  outs a2 * 0.85, a1 * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 15
</CsScore>
</CsoundSynthesizer>
