<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-multitap-modern.csd: Fifteen-Tap Reverberator
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gip2@global:i = 1.570796
groll1@global:i = 7000
groll2@global:i = 3000
groll3@global:i = 1000

ggain@global:i = 0.25

instr 1
  file:i = p4
  skip:i = p5
  it1a:i = p6
  it1b:i = p7
  it1c:i = p8
  it1d:i = p9
  it1e:i = p10
  g1a:i = p11
  g1b:i = p12
  g1c:i = p13
  g1d:i = p14
  g1e:i = p15
  loc1a:i = p16
  loc1b:i = p17
  loc1c:i = p18
  loc1d:i = p19
  loc1e:i = p20
  it2a:i = p21
  it2b:i = p22
  it2c:i = p23
  it2d:i = p24
  it2e:i = p25
  g2a:i = p26
  g2b:i = p27
  g2c:i = p28
  g2d:i = p29
  g2e:i = p30
  loc2a:i = p31
  loc2b:i = p32
  loc2c:i = p33
  loc2d:i = p34
  loc2e:i = p35
  it3a:i = p36
  it3b:i = p37
  it3c:i = p38
  it3d:i = p39
  it3e:i = p40
  g3a:i = p41
  g3b:i = p42
  g3c:i = p43
  g3d:i = p44
  g3e:i = p45
  loc3a:i = p46
  loc3b:i = p47
  loc3c:i = p48
  loc3d:i = p49
  loc3e:i = p50
  lg1a:i = sin(loc1a * gip2)
  rg1a:i = cos(loc1a * gip2)
  lg1b:i = sin(loc1b * gip2)
  rg1b:i = cos(loc1b * gip2)
  lg1c:i = sin(loc1c * gip2)
  rg1c:i = cos(loc1c * gip2)
  lg1d:i = sin(loc1d * gip2)
  rg1d:i = cos(loc1d * gip2)
  lg1e:i = sin(loc1e * gip2)
  rg1e:i = cos(loc1e * gip2)
  lg2a:i = sin(loc2a * gip2)
  rg2a:i = cos(loc2a * gip2)
  lg2b:i = sin(loc2b * gip2)
  rg2b:i = cos(loc2b * gip2)
  lg2c:i = sin(loc2c * gip2)
  rg2c:i = cos(loc2c * gip2)
  lg2d:i = sin(loc2d * gip2)
  rg2d:i = cos(loc2d * gip2)
  lg2e:i = sin(loc2e * gip2)
  rg2e:i = cos(loc2e * gip2)
  lg3a:i = sin(loc3a * gip2)
  rg3a:i = cos(loc3a * gip2)
  lg3b:i = sin(loc3b * gip2)
  rg3b:i = cos(loc3b * gip2)
  lg3c:i = sin(loc3c * gip2)
  rg3c:i = cos(loc3c * gip2)
  lg3d:i = sin(loc3d * gip2)
  rg3d:i = cos(loc3d * gip2)
  lg3e:i = sin(loc3e * gip2)
  rg3e:i = cos(loc3e * gip2)
  ain:a = soundin(file, skip)
  ain = ain * ggain
  tap1a:a = delay(ain, it1a)
  tap1b:a = delay(ain, it1b)
  tap1c:a = delay(ain, it1c)
  tap1d:a = delay(ain, it1d)
  tap1e:a = delay(ain, it1e)
  at1a:a = tap1a * g1a
  at1b:a = tap1b * g1b
  at1c:a = tap1c * g1c
  at1d:a = tap1d * g1d
  at1e:a = tap1e * g1e
  sum1:a = tap1a + tap1b + tap1c + tap1d + tap1e
  in2:a = tone(sum1, groll1)
  tap2a:a = delay(in2, it2a)
  tap2b:a = delay(in2, it2b)
  tap2c:a = delay(in2, it2c)
  tap2d:a = delay(in2, it2d)
  tap2e:a = delay(in2, it2e)
  at2a:a = tap2a * g2a
  at2b:a = tap2b * g2b
  at2c:a = tap2c * g2c
  at2d:a = tap2d * g2d
  at2e:a = tap2e * g2e
  sum2:a = tap2a + tap2b + tap2c + tap2d + tap2e
  in3:a = tone(sum2, groll2)
  tap3a:a = delay(in3, it3a)
  tap3b:a = delay(in3, it3b)
  tap3c:a = delay(in3, it3c)
  tap3d:a = delay(in3, it3d)
  tap3e:a = delay(in3, it3e)
  at3a:a = tap3a * g3a
  at3b:a = tap3b * g3b
  at3c:a = tap3c * g3c
  at3d:a = tap3d * g3d
  at3e:a = tap3e * g3e
  left1:a = (at1a * lg1a) + (at1b * lg1b) + (at1c * lg1c) + (at1d * lg1d) + (at1e * lg1e)
  left2:a = (at2a * lg2a) + (at2b * lg2b) + (at2c * lg2c) + (at2d * lg2d) + (at2e * lg2e)
  left3:a = (at3a * lg3a) + (at3b * lg3b) + (at3c * lg3c) + (at3d * lg3d) + (at3e * lg3e)
  leftout:a = left1 + left2 + left3
  right1:a = (at1a * rg1a) + (at1b * rg1b) + (at1c * rg1c) + (at1d * rg1d) + (at1e * rg1e)
  right2:a = (at2a * rg2a) + (at2b * rg2b) + (at2c * rg2c) + (at2d * rg2d) + (at2e * rg2e)
  right3:a = (at3a * rg3a) + (at3b * rg3b) + (at3c * rg3c) + (at3d * rg3d) + (at3e * rg3e)
  rightout:a = right1 + right2 + right3
  outs leftout, rightout

endin

instr 2
  file:i = p4
  skip:i = p5
  it1a:i = p6
  it1b:i = p7
  it1c:i = p8
  it1d:i = p9
  it1e:i = p10
  g1a:i = p11
  g1b:i = p12
  g1c:i = p13
  g1d:i = p14
  g1e:i = p15
  loc1a:i = p16
  loc1b:i = p17
  loc1c:i = p18
  loc1d:i = p19
  loc1e:i = p20
  it2a:i = p21
  it2b:i = p22
  it2c:i = p23
  it2d:i = p24
  it2e:i = p25
  g2a:i = p26
  g2b:i = p27
  g2c:i = p28
  g2d:i = p29
  g2e:i = p30
  loc2a:i = p31
  loc2b:i = p32
  loc2c:i = p33
  loc2d:i = p34
  loc2e:i = p35
  it3a:i = p36
  it3b:i = p37
  it3c:i = p38
  it3d:i = p39
  it3e:i = p40
  g3a:i = p41
  g3b:i = p42
  g3c:i = p43
  g3d:i = p44
  g3e:i = p45
  loc3a:i = p46
  loc3b:i = p47
  loc3c:i = p48
  loc3d:i = p49
  loc3e:i = p50
  lg1a:i = sin(loc1a * gip2)
  rg1a:i = cos(loc1a * gip2)
  lg1b:i = sin(loc1b * gip2)
  rg1b:i = cos(loc1b * gip2)
  lg1c:i = sin(loc1c * gip2)
  rg1c:i = cos(loc1c * gip2)
  lg1d:i = sin(loc1d * gip2)
  rg1d:i = cos(loc1d * gip2)
  lg1e:i = sin(loc1e * gip2)
  rg1e:i = cos(loc1e * gip2)
  lg2a:i = sin(loc2a * gip2)
  rg2a:i = cos(loc2a * gip2)
  lg2b:i = sin(loc2b * gip2)
  rg2b:i = cos(loc2b * gip2)
  lg2c:i = sin(loc2c * gip2)
  rg2c:i = cos(loc2c * gip2)
  lg2d:i = sin(loc2d * gip2)
  rg2d:i = cos(loc2d * gip2)
  lg2e:i = sin(loc2e * gip2)
  rg2e:i = cos(loc2e * gip2)
  lg3a:i = sin(loc3a * gip2)
  rg3a:i = cos(loc3a * gip2)
  lg3b:i = sin(loc3b * gip2)
  rg3b:i = cos(loc3b * gip2)
  lg3c:i = sin(loc3c * gip2)
  rg3c:i = cos(loc3c * gip2)
  lg3d:i = sin(loc3d * gip2)
  rg3d:i = cos(loc3d * gip2)
  lg3e:i = sin(loc3e * gip2)
  rg3e:i = cos(loc3e * gip2)
  in1:a, in2:a soundin file, skip
  // ain     =         ain * gigain
  tap1a:a = delay(in1, it1a)
  tap1b:a = delay(in1, it1b)
  tap1c:a = delay(in1, it1c)
  tap1d:a = delay(in1, it1d)
  tap1e:a = delay(in1, it1e)
  at1a:a = tap1a * g1a
  at1b:a = tap1b * g1b
  at1c:a = tap1c * g1c
  at1d:a = tap1d * g1d
  at1e:a = tap1e * g1e
  sum1:a = tap1a + tap1b + tap1c + tap1d + tap1e
  // ain2     tone      asum1, giroll1
  tap2a:a = delay(in2, it2a)
  tap2b:a = delay(in2, it2b)
  tap2c:a = delay(in2, it2c)
  tap2d:a = delay(in2, it2d)
  tap2e:a = delay(in2, it2e)
  at2a:a = tap2a * g2a
  at2b:a = tap2b * g2b
  at2c:a = tap2c * g2c
  at2d:a = tap2d * g2d
  at2e:a = tap2e * g2e
  sum2:a = tap2a + tap2b + tap2c + tap2d + tap2e
  in3:a = tone(sum2, groll2)
  tap3a:a = delay(in3, it3a)
  tap3b:a = delay(in3, it3b)
  tap3c:a = delay(in3, it3c)
  tap3d:a = delay(in3, it3d)
  tap3e:a = delay(in3, it3e)
  at3a:a = tap3a * g3a
  at3b:a = tap3b * g3b
  at3c:a = tap3c * g3c
  at3d:a = tap3d * g3d
  at3e:a = tap3e * g3e
  left1:a = (at1a * lg1a) + (at1b * lg1b) + (at1c * lg1c) + (at1d * lg1d) + (at1e * lg1e)
  left2:a = (at2a * lg2a) + (at2b * lg2b) + (at2c * lg2c) + (at2d * lg2d) + (at2e * lg2e)
  left3:a = (at3a * lg3a) + (at3b * lg3b) + (at3c * lg3c) + (at3d * lg3d) + (at3e * lg3e)
  leftout:a = left1 + left2 + left3
  right1:a = (at1a * rg1a) + (at1b * rg1b) + (at1c * rg1c) + (at1d * rg1d) + (at1e * rg1e)
  right2:a = (at2a * rg2a) + (at2b * rg2b) + (at2c * rg2c) + (at2d * rg2d) + (at2e * rg2e)
  right3:a = (at3a * rg3a) + (at3b * rg3b) + (at3c * rg3c) + (at3d * rg3d) + (at3e * rg3e)
  rightout:a = right1 + right2 + right3
  outs leftout, rightout

endin
</CsInstruments>
<CsScore>
i 1 0 10.000000 5 0 0.030243 0.067391 0.080443 0.095692 0.106696 0.700000 0.280000 0.112000 0.044800
    0.017920 0.101870 0.101218 0.123827 0.178924 0.173902 0.135053 0.177988 0.278580 0.420888
    0.487966 0.300000 0.210000 0.147000 0.102900 0.072030 0.468848 0.519407 0.683724 0.559628
    0.629442 0.181703 0.441584 0.667100 0.810717 1.031620 0.150000 0.135000 0.121500 0.109350
    0.098415 0.481580 0.271741 0.637698 0.741447 0.385553
</CsScore>
</CsoundSynthesizer>
