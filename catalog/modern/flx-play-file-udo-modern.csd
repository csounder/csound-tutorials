<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-play-file-udo-modern.csd: Play a File, Mono or Stereo
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode FilePlay, a, SKoo
  // gives mono output (if file is stereo, just the first channel is used)
  Sfil:S, kspeed:k, iskip:i, iloop:i xin
  if filenchnls(Sfil) == 1 then
  aout:a = diskin:a(Sfil, kspeed, iskip, iloop)
  else
  aout, a0:a diskin Sfil, kspeed, iskip, iloop
  endif
  xout aout
endop

opcode FilePlay, aa, SKoo
  // gives stereo output (if file is mono, the channel is duplicated)
  Sfil:S, kspeed:k, iskip:i, iloop:i xin
  chn:i = filenchnls(Sfil)
  if filenchnls(Sfil) == 1 then
  aL:a = diskin:a(Sfil, kspeed, iskip, iloop)
  aR:a = aL
  else
  aL, aR diskin Sfil, kspeed, iskip, iloop
  endif
  xout aL, aR
endop

instr 1
  Mono:a = FilePlay("fox.wav", 1)
  outs Mono * 0.85, Mono * 0.85
endin

instr 2
  aL:a, aR:a FilePlay "fox.wav", 1
  outs aL * 0.85, aR * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 4
i 2 4 4
</CsScore>
</CsoundSynthesizer>
