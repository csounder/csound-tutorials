<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-stencil-modern.csd: Pvstencil: Everything Below the Line
// Joachim Heintz. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// pvstencil simple
// example for CsoundQt
// written by joachim heintz
// mai 2009

gfftsize@global:i = 1024
gtab@global:i = ftgen(0, 0, gfftsize, 7, 1, gfftsize, 1)  // ftable just filled with 1

opcode TakeAll(Sfil:S, iloop:i):a
  // don't care whether your sound is mono or stereo
  chn:i = filenchnls(Sfil)
  if chn == 1 then
  aout:a = diskin2:a(Sfil, 1, 0, iloop)
  else                                                    // if stereo, just the first channel is taken
  aout, ano:a diskin2 Sfil, 1, 0, iloop
  endif
  xout aout
endop

instr 1
  Sfile:S = "BratscheMono.wav"                            // _Browse1
  sig:a = TakeAll(Sfile, 1)                               // 1=loop, 0=no loop
  fsig:f = pvsanal(sig, gfftsize, gfftsize / 4, gfftsize, 0)
  level:k init -26.8                                      // Level in dB, -80 to 0
  fstencil:f = pvstencil(fsig, 0, ampdb(level), gtab)
  aout:a = pvsynth(fstencil)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
