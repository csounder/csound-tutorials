<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev9-modern.csd: Echoes into Combs
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -9, 1, -.5, 90, 0, .5, 90)

instr 1
  dev1:i = 0.02
  max1:i = dev1 * 2.1
  file:i = p4
  skip:i = p5
  orig:i = p6
  irev:i = 1.-p6
  egain:i = 0.2
  cgain:i = 0.05
  again:i = orig / 2

  hpf:i = 50
  cmblpf:i = 2700
  eclp1:i = 0.1
  eclp2:i = 0.1327
  eclp3:i = 0.0639
  eclp4:i = 0.184
  ecrvt:i = 1.0
  combrvt:i = 1.8
  lpt1:i = 1 / 30
  lpt2:i = 1 / 38
  lpt3:i = 1 / 43
  lpt4:i = 1 / 51
  allrvt:i = 0.1
  raw:a = soundin("dl_break1.aif", skip)
  ec1:a = comb(raw, ecrvt, eclp1)
  ec2:a = comb(raw, ecrvt, eclp2)
  ec3:a = comb(raw, ecrvt, eclp3)
  ec4:a = comb(raw, ecrvt, eclp4)
  aec:a = ec1 + ec2 + ec3 + ec4
  echo1:a = atone(aec, hpf)
  // FUNC1 is raised amp=1 cosine with small DC (.05 )
  del1:a = oscil:a(dev1, 1.4, 1)
  del2:a = oscil:a(dev1, 1.63, 1)
  del3:a = oscil:a(dev1, 1.871, 1)
  ddl1:a delayr max1
  tap1:a = deltapi(del1)
  tap2:a = deltapi(del2)
  tap3:a = deltapi(del3)
  delayw echo1
  echo:a = (tap1 + tap2 + tap3)
  // acomb1   comb      aecho, icombrvt, ilpt1
  // acomb2   comb      aecho, icombrvt, ilpt2
  // acomb3   comb      aecho, icombrvt, ilpt3
  // acomb4   comb      aecho, icombrvt, ilpt4
  // asum     =         acomb1 + acomb2 + acomb3
  // acomb    tone      asum, icmblpf
  // acomb    =         acomb * icgain
  sum2:a = echo * egain

  // asum2    =         acomb + aecho
  ll1:a = alpass(sum2, allrvt, 0.006)
  ll2:a = alpass(sum2, allrvt, 0.007)
  ll3:a = alpass(raw, 2.0, 0.03)
  ll3lp:a = tone(ll3, 2000)
  arev:a = ll1 + ll2
  aout:a = (irev * arev) + (orig * raw) + (ll3lp * again)
  outall aout
endin
</CsInstruments>
<CsScore>
// f1 0 8193 9  .98 -.5 180  .02 .5  0
i 1 0 2 1 0 .6
</CsScore>
</CsoundSynthesizer>
