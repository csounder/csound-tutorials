<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev10-modern.csd: Wet Reverb with Twelve Combs
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// 2in 2out wet reverb
// i1 0 dur file skip gain
instr 1
  file:i = p4
  skip:i = p5
  igain:i = p6 * 3
  t1d1:i = 0.023
  t1d2:i = 0.027
  t1d3:i = 0.031
  t2d1:i = 0.029
  t2d2:i = 0.039
  t2d3:i = 0.037
  tapgain:i = 0.2
  allrvt:i = 2.0
  lpfraw:i = 3000
  combrvt:i = 2.5
  lpt1a:i = 1 / 79.3
  lpt1b:i = 1 / 69.3
  lpt1c:i = 1 / 59.3
  lpt2a:i = 1 / 73.3
  lpt2b:i = 1 / 64.3
  lpt2c:i = 1 / 55.3
  combgain:i = 0.33
  comblpf:i = 600
  a1in:a, a2in:a soundin "beat1.aif", skip
  a1in = a1in * igain
  a2in = a2in * igain
  tap1a:a = delay(a1in, t1d1)
  tap1b:a = delay(a1in, t1d2)
  tap1c:a = delay(a1in, t1d3)
  tap2a:a = delay(a2in, t2d1)
  tap2b:a = delay(a2in, t2d2)
  tap2c:a = delay(a2in, t2d3)
  tap1sum:a = (tap1a + tap1b + tap1c) * tapgain
  tap2sum:a = (tap2a + tap2b + tap2c) * tapgain
  all1:a = alpass(tap1sum, allrvt, 0.06)
  all2:a = alpass(tap2sum, allrvt, 0.06)
  in1sum:a = a1in + all1
  in2sum:a = a2in + all2
  raw1:a = atone(in1sum, lpfraw)
  raw2:a = atone(in2sum, lpfraw)
  // midlevel reverb
  comb1a:a = comb(raw1, combrvt, lpt1a)
  comb1b:a = comb(raw1, combrvt, lpt1b)
  comb1c:a = comb(raw1, combrvt, lpt1c)
  comb2a:a = comb(raw2, combrvt, lpt2a)
  comb2b:a = comb(raw2, combrvt, lpt2b)
  comb2c:a = comb(raw2, combrvt, lpt2c)
  combsum1:a = (comb1a + comb1b + comb1c)
  combsum2:a = (comb2a + comb2b + comb2c)
  lpfc1:a = tone(combsum1, comblpf)
  lpfc2:a = tone(combsum2, comblpf)
  cdel1:a = delay(lpfc1, 0.03)
  cdel1 = cdel1 * 0.4
  cdel2:a = delay(lpfc2, 0.015)
  cdel2 = cdel2 * 0.4
  lpfc1 = lpfc1 + cdel1
  lpfc2 = lpfc2 + cdel2
  // sum     raw + comb
  rcsum1:a = lpfc1 + raw1
  rcsum2:a = lpfc2 + raw2
  echorvt:i = 4.5
  elpt1a:i = 0.237
  elpt1b:i = 0.391
  elpt1c:i = 0.473
  elpt2a:i = 0.221
  elpt2b:i = 0.385
  elpt2c:i = 0.507
  rawgain:i = 0.6
  lpfcgain:i = 0.1
  echogain:i = 0.1
  echo1a:a = comb(rcsum1, echorvt, elpt1a)
  echo1b:a = comb(rcsum1, echorvt, elpt1b)
  echo1c:a = comb(rcsum1, echorvt, elpt1c)
  echo2a:a = comb(rcsum2, echorvt, elpt2a)
  echo2b:a = comb(rcsum2, echorvt, elpt2b)
  echo2c:a = comb(rcsum2, echorvt, elpt2c)
  echo1sum:a = (echo1a + echo1b + echo1c)
  echo2sum:a = (echo2a + echo2b + echo2c)
  out1:a = (raw1 * rawgain) + (lpfc1 * lpfcgain) + (echo1sum * echogain)
  out2:a = (raw2 * rawgain) + (lpfc2 * lpfcgain) + (echo2sum * echogain)
  outs (out1) * 2.6, (out2) * 2.6
endin
</CsInstruments>
<CsScore>
i 1 0 3 1 0 .5
</CsScore>
</CsoundSynthesizer>
