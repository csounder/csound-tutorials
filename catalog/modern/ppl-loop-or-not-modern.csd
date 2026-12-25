<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-loop-or-not-modern.csd: Mincer, Loop or Not
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSnd@global:S = "fox.wav"
gftsnd@global:i = ftgen(0, 0, 0, 1, gSnd, 0, 0, 1)

instr 1
  // receive the widget values
  loopstart:k init 0.4              // loopstart, 0 to 1e+12
  loopend:k = 1.5                   // loopend, 0 to 1e+12
  loop:k init 0                     // loop

  // setting general values
  sndlen:i = filelen(gSnd)
  sound:k init 1                    // start with sound
  ndxrelprv:k init -1               // value of kndxrel in the previous k-cycle
  end:k init 0                      // 1 if no loop and end has been reached
  start01:k = loopstart / sndlen    // start in 0-1 range
  end01:k = loopend / sndlen        // end in 0-1 range
  fqbas:i = 1 / sndlen              // phasor frequency for the whole file
  // set kloopend to isndlen if 0 or larger than isndlen
  loopend = (loopend == 0 || loopend > sndlen ? sndlen : loopend)

  // calculate time pointer for mincer
  fqrel:k = fqbas / (end01 - start01) // phasor frequency for the selected section
  fac:k = (loopend - loopstart)     // factor because of relative length
  strt:k = loopstart
  andxrel:a = phasor:a(fqrel)

  // make "sound" or "no sound" depending on the loop button
  kndxrel:k = max_k(andxrel, 1, 1)  // maximum of andxrel in this k-cycle
  // if loop selected, make contiuous sound
  if loop == 1 then
  sound = 1
  end = 0
  // if no loop selected ...
  else
  // ...make sound if end of file has not been reached ...
  if kndxrel > ndxrelprv && end == 0 then
  sound = 1
  // ...otherwise stop sound and tell that the end has been reached
  else
  sound = 0
  end = 1
  endif
  endif

  // calculate audio and output result
  if sound == 1 && end == 0 then
  timpt:a = andxrel * fac + strt
  snd:a = mincer:a(timpt, 1, 1, gftsnd, 1)
  else
  snd = 0
  endif
  outall snd

  // set kndxrel as kndxrelprv in the next k-cycle
  ndxrelprv = kndxrel

endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
