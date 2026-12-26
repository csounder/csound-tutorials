<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-beatrepeat-modern.csd: Beat Repeat
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1

  InL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  InR:a = InL

  dur:k init 0.25                        // Duration, 0.001 to 30
  kpitch:k init 1                        // Pitch, 0.25 to 4
  loop:k init 1                          // Loop, 0 to 1
  dur init 1

  if (loop == 1) then
repeat:
  bufferL:a, trig:k sndloop InL, kpitch, loop, i(dur), 0
  bufferR:a, trig sndloop InR, kpitch, loop, i(dur), 0
  rireturn
  bufscale:a = a(1)
  inscale:a = a(0)

  endif
  if (loop == 0) then
  reinit repeat
  bufscale = 0
  inscale = 1
  endif
  outs ((InL * inscale) + (bufferL * bufscale)) * 0.85, ((InR * inscale) + (bufferR * bufscale)) * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
