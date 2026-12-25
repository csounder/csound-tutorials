<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-ensemble-chorus-modern.csd: Stereo Ensemble Chorus
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab10@global:i = ftgen(10, 0, 65536, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, .05)

// .orc

opcode ensembleChorus, aa, akkkkiip
  // kdpth 0 - kdelay, kmin/max = cps
  ain:a, kdelay:k, dpth:k, kmin:k, kmax:k, numvoice:i, wave:i, icount:i xin
  ncr:i = 1 / (numvoice)

  if (icount == numvoice) goto out
  inl:a, inr:a ensembleChorus ain, kdelay, dpth, kmin, kmax, numvoice, wave, icount + 1

out:

max:
  imax:i = i(kmax)
  if (kmax != imax) then
  reinit max
  endif

  ratemax:i = unirand:i(imax)
  rireturn
  alfo:a = oscil:a(dpth, ratemax + kmin, wave)
  del:a = vdelay3(ain / (numvoice * 0.5), (kdelay + alfo) * 1000, 1000)
  al:a = inl + del * ncr * icount
  ar:a = inr + del * (1 - ncr * icount)
  xout al, ar
endop

instr 1
  ain:a = buzz(20000, 120, 100, 1)
  al:a, ar:a ensembleChorus ain, 0.01, 0.005, 0.75, 1, 12, 10
  outs al / 14895, ar / 14895
endin
</CsInstruments>
<CsScore>
// .sco

i 1 0 10
</CsScore>
</CsoundSynthesizer>
