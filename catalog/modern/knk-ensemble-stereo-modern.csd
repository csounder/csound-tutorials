<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-ensemble-stereo-modern.csd: Ensemble Chorus in Stereo
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

// stereo ensemble originally based on Bob rhainey's ensembleChorus UDO
opcode ensemblest, aa, akjp
  ain:a, depth:k, numvoice0:i, icount:i xin
  numvoice:i = numvoice0

  numvoice = (numvoice == -1 ? 4 : numvoice)  // defaults to four voices
  dpscale:k = depth * 0.03
  imax:i = 0.7

  ncr:i = 1 / (numvoice)

  if (icount >= numvoice) goto out
  inl:a, inr:a ensemblest ain, depth, numvoice, icount + 1
out:

  alfo:a = rspline:a(dpscale * 0.5, dpscale, 1, 3)

  del:a = vdelay3(ain / (numvoice * 0.5), alfo * 1000, 4000)

  al:a = inl + del * ncr * icount
  ar:a = inr + del * (1 - ncr * icount)
  xout al, ar
  clear inl, inr
endop

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  depth:k init 0.5                            // Depth, 0 to 1
  send:k init 0.15                            // Reverb, 0 to 1
  env:k = linen:k(amp, 0.25, p3, 0.4)
  kcps:k init icps
  saw:a = vco2(env * 0.6, kcps)
  aL:a, aR:a ensemblest saw, depth, 5
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                      // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
