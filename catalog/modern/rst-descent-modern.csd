<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-descent-modern.csd: Descent
// William Pete Moss. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab4@global:i = ftgen(4, 0, 8193, 20, 4)
Tab10@global:i = ftgen(10, 0, 8192, 10, 1)
Tab51@global:i = ftgen(51, 0, 8193, 5, 1, 8192, .0001)
Tab71@global:i = ftgen(71, 0, 8193, 20, 6)
Tab100@global:i = ftgen(100, 0, 8193, 9, .25, 1.0, 0.0)

ga1@global:a init 0
ga2@global:a init 0

instr 1
  ifq:i = (0.0594 * p4 + 1) * 880  // a mistake in tuning that produced interesting results
  amp:i = p5
  ipan:i = p6
  anoise:a = rand:a(1000)
  a1:a = butterbp(anoise, ifq, 0.03 * ifq)
  a2:a = butterbp(anoise, ifq * 2, 0.03 * ifq * 2)
  a3:a = butterbp(anoise, ifq * 3, 0.03 * ifq * 3)
  ii:i = 0
loop:
  ii = ii + 1
  a1 = butterbp(a1, ifq, 0.03 * ifq)
  a1 = balance(a1, anoise)
  a2 = butterbp(a2, ifq * 2, 0.03 * ifq * 2)
  a2 = balance(a2, anoise)
  a3 = butterbp(a3, ifq * 3, 0.03 * ifq * 3)
  a3 = balance(a3, anoise)
  if ii < 20 goto loop
  env:k = oscil1i(0, 1, p3, 4)
  a4:a = ((a1 + a2 * 0.8 + a3 * 0.65) / 2675) * amp * env
  ilt:i = tablei:i((1 - ipan), 100, 1)
  irt:i = tablei:i(ipan, 100, 1)
  outs a4 * ilt, a4 * irt
  ga1 = ga1 + a4 * ilt
  ga2 = ga2 + a4 * irt
endin

instr 2
  dur:i = p3
  amp:i = p4
  ifq:i = p5
  cycle:i = p6

  phase:k = phasor:k(1 / cycle)    // speed at which tables are scanned
  envlp:k = linen:k(amp, 15, dur, 15)

  amp1:k = table:k(phase, 71, 1, 0, 1)
  cps1:k = tablei:k(phase, 51, 1, 0, 1)
  sig1:a = oscili:a(amp1, cps1 * ifq, 10)

  amp2:k = table:k(phase + 0.1, 71, 1, 0, 1)
  cps2:k = tablei:k(phase + 0.1, 51, 1, 0, 1)
  sig2:a = oscili:a(amp2, cps2 * ifq, 10)

  amp3:k = table:k(phase + 0.2, 71, 1, 0, 1)
  cps3:k = tablei:k(phase + 0.2, 51, 1, 0, 1)
  sig3:a = oscili:a(amp3, cps3 * ifq, 10)

  amp4:k = table:k(phase + 0.3, 71, 1, 0, 1)
  cps4:k = tablei:k(phase + 0.3, 51, 1, 0, 1)
  sig4:a = oscili:a(amp4, cps4 * ifq, 10)

  amp5:k = table:k(phase + 0.4, 71, 1, 0, 1)
  cps5:k = tablei:k(phase + 0.4, 51, 1, 0, 1)
  sig5:a = oscili:a(amp5, cps5 * ifq, 10)

  amp6:k = table:k(phase + 0.5, 71, 1, 0, 1)
  cps6:k = tablei:k(phase + 0.5, 51, 1, 0, 1)
  sig6:a = oscili:a(amp6, cps6 * ifq, 10)

  amp7:k = table:k(phase + 0.6, 71, 1, 0, 1)
  cps7:k = tablei:k(phase + 0.6, 51, 1, 0, 1)
  sig7:a = oscili:a(amp7, cps7 * ifq, 10)

  amp8:k = table:k(phase + 0.7, 71, 1, 0, 1)
  cps8:k = tablei:k(phase + 0.7, 51, 1, 0, 1)
  sig8:a = oscili:a(amp8, cps8 * ifq, 10)

  amp9:k = table:k(phase + 0.8, 71, 1, 0, 1)
  cps9:k = tablei:k(phase + 0.8, 51, 1, 0, 1)
  sig9:a = oscili:a(amp9, cps9 * ifq, 10)

  amp10:k = table:k(phase + 0.9, 71, 1, 0, 1)
  cps10:k = tablei:k(phase + 0.9, 51, 1, 0, 1)
  sig10:a = oscili:a(amp10, cps10 * ifq, 10)

  sig11:a = oscili:a(envlp * 3, 55, 10)

  asum:a = sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8 + sig9 + sig10
  outs asum * envlp + sig11, asum * envlp + sig11
  ga1 = ga1 + asum * envlp
  ga2 = ga2 + asum * envlp
endin

instr 3
  amp:i = p4
  ifq:i = cpspch(p5)
  ipan:i = p6
  vib:k = oscil:k(15, 5, 10)
  a1:a = pluck(amp, ifq + vib, ifq, 10, 1)
  a2:a = reverb(a1, 2)
  ilt:i = tablei:i((1 - ipan), 100, 1)
  irt:i = tablei:i(ipan, 100, 1)
  outs a2 * ilt, a2 * irt
endin

instr 99
  alt:a = reverb2(ga1 * 0.2 + ga2 * 0.08, p4, 0.3)
  art:a = reverb2(ga1 * 0.08 + ga2 * 0.2, p4, 0.3)
  outs alt, art
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
// pchdev
i 1 0 40 7 .305 .5

i 1 24 16 0 .305 0

i 1 24 16 -2 .305 1

//       idur   iamp  ifq  icycle time

i 99 0 36 2
e
</CsScore>
</CsoundSynthesizer>
