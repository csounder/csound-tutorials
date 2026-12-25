<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-live-coding-loops-modern.csd: Live Coding with Metronomes
// Hlöðver Sigurðsson. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(1, 0, 2^10, 10, 1)
gCos@global:i = ftgen(0, 0, 2^10, 11, 1)

opcode perc_set(kampDb:k, Sval:S):a
  // Very primitive percussion instruments
  // Made by Hlödver Sigurdsson
  amp:k = ampdb(kampDb)
  if (strcmpk(Sval, "hihat") == 0) then
  aenv:a = expon:a(1, 0.125, 0.005)
  arand:a = dust:a(amp, 10000)
  aut:a = aenv * arand
  elseif (strcmpk(Sval, "kick") == 0) then
  k1:k = expon:k(90, p3, 20)
  kenv:k = expon:k(0.7, p3 / 2, 0.03)
  amp1:k = kenv * amp
  a1:a = oscil:a(amp1, k1, gCos)
  outs a1, a1
  elseif (strcmpk(Sval, "snare") == 0) then
  env1:k = expon:k(1, 0.25, 0.001)
  amp1 = amp * env1
  a1 = oscil:a(amp1, 240, gCos)
  amp = expon:k(0.5, 0.2, 0.1)
  amp = amp * amp
  arand = dust2:a(amp, 10000)
  outs a1 * 0.5 + (arand * 0.2), a1 * 0.5 + (arand * 0.2)
  elseif (strcmpk(Sval, "snare1") == 0) then
  env1 = expon:k(1, 0.25, 0.001)
  amp1 = amp * env1
  a1 = oscil:a(amp1, 100, gCos)
  amp = expon:k(0.5, 0.2, 0.1)
  amp = amp * amp
  arand = dust2:a(amp, 10000)
  outs a1 * 0.7 + (arand * 0.2), a1 * 0.7 + (arand * 0.2)
  elseif (strcmpk(Sval, "Snare2") == 0) then
  env1 = expon:k(1, 0.25, 0.001)
  amp1 = amp * env1
  a1 = oscil:a(amp1, 180, gCos)
  amp = expon:k(0.5, 0.2, 0.1)
  amp = amp * amp
  arand = dust2:a(amp, 10000)
  outs a1 + (arand * 0.2), a1 + (arand * 0.2)
  elseif (strcmpk(Sval, "snare3") == 0) then
  env1 = expon:k(1, 0.25, 0.001)
  amp1 = amp * env1
  a1 = oscil:a(amp1, 70, gCos)
  amp = expon:k(0.5, 0.2, 0.1)
  amp = amp * amp
  arand = dust2:a(amp, 10000)
  outs a1 * 0.7 + (arand * 0.2), a1 * 0.7 + (arand * 0.2)
  endif
  xout aut
endop

gSaw@global:i = ftgen(0, 0, 2^10, 10, 1, 1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6, 1 / 7, 1 / 8, 1 / 9)

opcode declick(ain:a):a
  if p3 < 0.2 then
  env:a = linseg:a(0, 0.001, 1, p3 - 0.01, 1, 0.008, 0, 0.01, 0)
  else
  env = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  endif
  xout ain * env                                          // apply envelope and write output
endop

opcode phmod(amp0:i, freq:i):a
  // Simple phase modulator
  // Hlödver Sigurdsson
  amp:i = amp0
  amp = ampdb(amp)
  ut1:a = phasor:a(freq)
  kline:k = line:k(freq, 0.1, freq * 2)
  line2:k = line:k(freq * 4, 0.1, freq)
  ut2:a = phasor:a(freq * 1.5)
  ut3:a = ut2 * ut2 * ut1
  ut4:a = ut2 * ut3
  ut5:a = declick(ut4 * amp)
  xout ut5 / 2
endop

opcode sawtooth(amp0:i, freq:i):a
  amp:i = amp0
  amp = ampdb(amp)
  aut:a = oscil:a(amp, freq, gSaw)
  res:a = reson(aut, freq / 2, freq / 3.5)
  asum:a = sum:a(aut, res)
  ut2:a = declick(asum / 2)
  xout aut
endop

opcode sweet(amp0:i, freq:i):a
  amp:i = amp0
  amp = ampdb(amp)
  AmpEnv:k = adsr:k(0.2, 0.01, 1, 2)
  FreEnv:k = adsr:k(0.4, 1.2, 0.7, 2)
  Saw1:a = vco2(amp, freq, 4, 0.5)
  Saw2:a = vco2(amp, freq * 1.005, 4, 0.5)
  Filt:a = butlp((Saw1 + Saw2), FreEnv * 800 + 600)
  decl:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  aOut:a = Filt * AmpEnv
  aOut = aOut * decl
  xout aOut * decl
endop

gIndex@global:i = 0                                       // despite being called index, it is actually a counter.

instr 1
  gIndex += 1
  iPattern1:i[] = fillarray:i(1 / 2, 1 / 4, 1 / 6, 1)     // play around with these values
  iPattern2:i[] = fillarray:i(1, 1, 1 / 4, 1)
  iPattern3:i[] = fillarray:i(1 / 4, 1 / 2, 1 / 4, 1 / 2)
  iFreqs:i[] = fillarray:i(195, 120, 190, 100)

  Metro1:k = metro(1 / iPattern1[gIndex % lenarray(iPattern1)]) // Leave these as it is,
  kMetro2:k = metro(1 / iPattern2[gIndex % lenarray(iPattern2)]) // but make sure that the
  Metro3:k = metro(1 / iPattern3[gIndex % lenarray(iPattern3)]) // idea of modulo '%' is
  Metro4:k = metro(1 / iPattern1[int(rnd(lenarray(iPattern1)))]) // firmly understood.

  schedkwhen Metro1, 0, 0, "hihat", 0, 0.1                // play around with p2 and p3 fields
  schedkwhen kMetro2, 0, 0, "kick", 0, 0.2
  schedkwhen Metro3, 0, 0, "snare", 1 / 2, 0.2
  schedkwhen Metro4, 0, 0, "synth", 0, 0.1, iFreqs[gIndex % lenarray(iFreqs)]
endin

instr hihat
  aout:a = perc_set(-22, "hihat")                         // in the perc_set opcode there is defined "hihat"
  outs aout, aout                                         // but it should not be confused with the instrument
endin                                                     // definition of hihat, same goes for kick and snare.

instr kick
  aout:a = perc_set(-13, "kick")
  outs aout, aout
endin

instr snare
  // aout perc_set -13, "snare"  ;uncomment and comment snare3 and evaluate.
  aout:a = perc_set(-13, "snare3")
  outs aout, aout
endin

instr synth
  // aout phmod -20, p4       ;uncomment and comment sawtooth and evaluate.
  aout:a = sawtooth(-24, p4)
  // aout moogvcf2 aout, 300, 0.9  ;adding filters live can be effective.
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
