<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-recursive-diskin-modern.csd: A Crowd from One Voice
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode RecursiveDiskin, a, ikiiiip

  file:i, kpitch:k, skiptime:i, iwrap:i, format:i, num:i, cnt:i xin

  if (cnt > num) goto skip1

  // ar1 [,ar2] [, ar3] [, ar4] diskin ifilcod, kpitch [, iskiptim]
  // [,iwraparound] [, iformat]

  ar1:a = diskin:a(file, kpitch, skiptime, iwrap, format)
  ar1 = ar1 * 0.2  // scale amplitude for recrusive calls

  a1:a = RecursiveDiskin(file, kpitch + 0.3, skiptime + 0.2, iwrap, format, num, cnt + 1)

skip1:

  xout ar1 + a1

endop

instr 1
  dur:i = p3
  amp:i = p4
  pitchstart:i = p5
  pitchend:i = p6
  file:i = p7
  skiptime:i = p8
  iwrap:i = p9
  format:i = p10
  num:i = p11
  cnt:i = p12

  // ar1 [,ar2] [, ar3] [, ar4] diskin ifilcod, kpitch [, iskiptim] [,iwraparound] [, iformat]

  kpitch:k = line:k(pitchstart, dur, pitchend)

  sig:a = RecursiveDiskin(file, kpitch, skiptime, iwrap, format, num, cnt)

  outall (sig * amp) * 11

endin
</CsInstruments>
<CsScore>
i 1 0 6 .3 .5 .5 "sp_hamlet.aif" 0 1 4 10 .01
e
</CsScore>
</CsoundSynthesizer>
