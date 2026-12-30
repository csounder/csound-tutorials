<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-hunkins-gloria-sempiternum-modern.csd: Gloria Sempiternum
// Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, 10, 1, 0, 0, .002, 0, .006, .0003)
Tab10@global:i = ftgen(10, 0, 512, 8, 0, 512, 1)
Tab11@global:i = ftgen(11, 0, 512, 8, 0, 512, 100)
Tab12@global:i = ftgen(12, 0, 512, 8, 1, 512, .5)
Tab13@global:i = ftgen(13, 0, 513, 8, 1, 513, 0)

seed 0

instr 10

  srate:i = sr * 2.13
  iport:i = 0.01
  porta:i = 0.1
  ipitch:i = 2500

  port2:i = 4 * 1

  time:k = times:k()
  ampa:k = linsegr:k(0, 0.01 + 0, 0, 10, 1, 180, 1, 10, 0)
  if (time >= 180) && (180 > 0) then
  turnoff2 10, 0, 1
  endif

  wait2:i = random:i(5 * 1, 20 * 1)
  next2:k init 0 + 10 + wait2
  trig2:k = trigger(time, next2, 0)
  if trig2 == 1 then
  tremd:k = rnd31:k(1, 0.475)
  len2:k = random:k(5 * 1, 8 * 1)
  next2 = next2 + len2
  endif
  tremd = tlineto(abs(tremd), port2, trig2)

  wait3:i = random:i(5 * 1, 20 * 1)
  next3:k init 0 + 10 + wait3
  trig3:k = trigger(time, next3, 0)
  if trig3 == 1 then
  tremf:k = rnd31:k(1, 0.475)
  len3:k = random:k(5 * 1, 8 * 1)
  next3 = next3 + len3
  endif
  tremf = tlineto(abs(tremf), port2, trig3)

  wait4:i = random:i(5 * 1, 20 * 1)
  next4:k init 0 + 10 + wait4
  trig4:k = trigger(time, next4, 0)
  if trig4 == 1 then
  factor:k = rnd31:k(1, 0.475)
  len4:k = random:k(5 * 1, 8 * 1)
  next4 = next4 + len4
  endif
  factor = tlineto(abs(factor), port2, trig4)

  wait5:i = random:i(5 * 1, 20 * 1)
  next5:k init 0 + 10 + wait5
  trig5:k = trigger(time, next5, 0)
  if trig5 == 1 then
  rff:k = rnd31:k(1, 0.475)
  len5:k = random:k(5 * 1, 8 * 1)
  next5 = next5 + len5
  endif
  rff = tlineto(abs(rff), port2, trig5)

  wait6:i = random:i(5 * 1, 20 * 1)
  next6:k init 0 + 10 + wait6
  trig6:k = trigger(time, next6, 0)
  if trig6 == 1 then
  rampd:k = rnd31:k(1, 0.475)
  len6:k = random:k(5 * 1, 8 * 1)
  next6 = next6 + len6
  endif
  rampd = tlineto(abs(rampd), port2, trig6)

  wait7:i = random:i(5 * 1, 20 * 1)
  next7:k init 0 + 10 + wait7
  trig7:k = trigger(time, next7, 0)
  if trig7 == 1 then
  rampf:k = rnd31:k(1, 0.475)
  len7:k = random:k(5 * 1, 8 * 1)
  next7 = next7 + len7
  endif
  rampf = tlineto(abs(rampf), port2, trig7)

  wait8:i = random:i(5 * 1, 20 * 1)
  next8:k init 0 + 10 + wait8
  trig8:k = trigger(time, next8, 0)
  if trig8 == 1 then
  isaw:k = rnd31:k(1, 0.475)
  len8:k = random:k(5 * 1, 8 * 1)
  next8 = next8 + len8
  endif
  isaw = tlineto(abs(isaw), port2, trig8)

  wait9:i = random:i(5 * 1, 20 * 1)
  next9:k init 0 + 10 + wait9
  trig9:k = trigger(time, next9, 0)
  if trig9 == 1 then
  isaw2:k = rnd31:k(1, 0.475)
  len9:k = random:k(5 * 1, 8 * 1)
  next9 = next9 + len9
  endif
  isaw2 = tlineto(abs(isaw2), port2, trig9)

  wait10:i = random:i(5 * 1, 20 * 1)
  next10:k init 0 + 10 + wait10
  trig10:k = trigger(time, next10, 0)
  if trig10 == 1 then
  revamp:k = rnd31:k(1, 0.42)
  len10:k = random:k(5 * 1, 8 * 1)
  next10 = next10 + len10
  endif
  revamp = tlineto(abs(revamp), port2, trig10)

  wait11:i = random:i(5 * 1, 20 * 1)
  next11:k init 0 + 10 + wait11
  trig11:k = trigger(time, next11, 0)
  if trig11 == 1 then
  plus:k = rnd31:k(1, 0.475)
  len11:k = random:k(5 * 1, 8 * 1)
  next11 = next11 + len11
  endif
  plus = tlineto(abs(plus), port2, trig11)

  // midi

  // amp from midi controller
  amp:k = ampa * 1000
  amp = port(amp, porta)

  // tremolo
  tremd = tremd * 800
  tremf = 0.5 + (tremf * 1.5)
  amp3:k = rspline:k(0, tremd, tremf, tremf)
  trem:k = amp3 * ampa
  amp4:k = rspline:k(0, tremd, tremf, tremf)
  trem2:k = amp4 * ampa

  // freq factor
  factor = factor * 60
  factor = port(factor, iport)

  // random freq factor
  rff = 0.2 + (rff * 0.8)

  // random amp
  rampf = 1 + (rampf * 14)

  // spectral amplitude weight
  isaw = -14 + (isaw * 47)
  isaw = port(isaw, porta)
  // random weight
  isaw2 = isaw2 * 30
  risaw:k = randomi:k(0, -isaw2, 1)
  risaw = port(risaw, porta)

  // reverb
  revamp = 0.5 + (revamp * 0.47)

  // pitch
  plus = 115 + (plus * 55)
  plus = port(plus, 0.03)

  // midi

  // spectral amplitude weight
  // equal /

  tsaw:i = 13

  if (isaw > 17) then
  isaw = isaw - 17

  isaw32:k = 0
  isaw31:k = isaw + risaw
  isaw30:k = 2 * (isaw + risaw)
  isaw29:k = 3 * (isaw + risaw)
  isaw28:k = 4 * (isaw + risaw)
  isaw27:k = 5 * (isaw + risaw)
  isaw26:k = 6 * (isaw + risaw)
  isaw25:k = 7 * (isaw + risaw)
  isaw24:k = 8 * (isaw + risaw)
  isaw23:k = 9 * (isaw + risaw)
  isaw22:k = 10 * (isaw + risaw)
  isaw21:k = 11 * (isaw + risaw)
  isaw20:k = 12 * (isaw + risaw)
  isaw19:k = 13 * (isaw + risaw)
  isaw18:k = 14 * (isaw + risaw)
  isaw17:k = 15 * (isaw + risaw)
  isaw16:k = 16 * (isaw + risaw)
  isaw15:k = 17 * (isaw + risaw)
  isaw14:k = 18 * (isaw + risaw)
  isaw13:k = 19 * (isaw + risaw)
  isaw12:k = 20 * (isaw + risaw)
  isaw11:k = 21 * (isaw + risaw)
  isaw10:k = 22 * (isaw + risaw)
  isaw9:k = 23 * (isaw + risaw)
  isaw8:k = 24 * (isaw + risaw)
  isaw7:k = 25 * (isaw + risaw)
  isaw6:k = 26 * (isaw + risaw)
  isaw5:k = 27 * (isaw + risaw)
  isaw4:k = 28 * (isaw + risaw)
  isaw3:k = 29 * (isaw + risaw)
  isaw2 = 30 * (isaw + risaw)
  isaw1:k = 31 * (isaw + risaw)

  kgoto later
  endif

  isaw = 17 - isaw

  isaw1 = 0
  isaw2 = isaw + risaw
  isaw3 = 2 * (isaw + risaw)
  isaw4 = 3 * (isaw + risaw)
  isaw5 = 4 * (isaw + risaw)
  isaw6 = 5 * (isaw + risaw)
  isaw7 = 6 * (isaw + risaw)
  isaw8 = 7 * (isaw + risaw)
  isaw9 = 8 * (isaw + risaw)
  isaw10 = 9 * (isaw + risaw)
  isaw11 = 10 * (isaw + risaw)
  isaw12 = 11 * (isaw + risaw)
  isaw13 = 12 * (isaw + risaw)
  isaw14 = 13 * (isaw + risaw)
  isaw15 = 14 * (isaw + risaw)
  isaw16 = 15 * (isaw + risaw)
  isaw17 = 16 * (isaw + risaw)
  isaw18 = 17 * (isaw + risaw)
  isaw19 = 18 * (isaw + risaw)
  isaw20 = 19 * (isaw + risaw)
  isaw21 = 20 * (isaw + risaw)
  isaw22 = 21 * (isaw + risaw)
  isaw23 = 22 * (isaw + risaw)
  isaw24 = 23 * (isaw + risaw)
  isaw25 = 24 * (isaw + risaw)
  isaw26 = 25 * (isaw + risaw)
  isaw27 = 26 * (isaw + risaw)
  isaw28 = 27 * (isaw + risaw)
  isaw29 = 28 * (isaw + risaw)
  isaw30 = 29 * (isaw + risaw)
  isaw31 = 30 * (isaw + risaw)
  isaw32 = 31 * (isaw + risaw)

later:
  saw1:k = tablei:k(isaw1, tsaw)
  saw2:k = tablei:k(isaw2, tsaw)
  saw3:k = tablei:k(isaw3, tsaw)
  saw4:k = tablei:k(isaw4, tsaw)
  saw5:k = tablei:k(isaw5, tsaw)
  saw6:k = tablei:k(isaw6, tsaw)
  saw7:k = tablei:k(isaw7, tsaw)
  saw8:k = tablei:k(isaw8, tsaw)
  saw9:k = tablei:k(isaw9, tsaw)
  saw10:k = tablei:k(isaw10, tsaw)
  saw11:k = tablei:k(isaw11, tsaw)
  saw12:k = tablei:k(isaw12, tsaw)
  saw13:k = tablei:k(isaw13, tsaw)
  saw14:k = tablei:k(isaw14, tsaw)
  saw15:k = tablei:k(isaw15, tsaw)
  saw16:k = tablei:k(isaw16, tsaw)
  saw17:k = tablei:k(isaw17, tsaw)
  saw18:k = tablei:k(isaw18, tsaw)
  saw19:k = tablei:k(isaw19, tsaw)
  saw20:k = tablei:k(isaw20, tsaw)
  saw21:k = tablei:k(isaw21, tsaw)
  saw22:k = tablei:k(isaw22, tsaw)
  saw23:k = tablei:k(isaw23, tsaw)
  saw24:k = tablei:k(isaw24, tsaw)
  saw25:k = tablei:k(isaw25, tsaw)
  saw26:k = tablei:k(isaw26, tsaw)
  saw27:k = tablei:k(isaw27, tsaw)
  saw28:k = tablei:k(isaw28, tsaw)
  saw29:k = tablei:k(isaw29, tsaw)
  saw30:k = tablei:k(isaw30, tsaw)
  saw31:k = tablei:k(isaw31, tsaw)
  saw32:k = tablei:k(isaw32, tsaw)

  // END of spectral amplitude weight

  // calculate random amplitude and freq for each oscilator
  ira2:i = random:i(0.2, 1)
  ira3:i = random:i(0.2, 1)
  ira4:i = random:i(0.2, 1)
  ira5:i = random:i(0.2, 1)
  ira6:i = random:i(0.2, 1)
  ira7:i = random:i(0.2, 1)
  ira8:i = random:i(0.2, 1)
  ira9:i = random:i(0.2, 1)
  ira10:i = random:i(0.2, 1)
  ira11:i = random:i(0.2, 1)
  ira12:i = random:i(0.2, 1)
  ira13:i = random:i(0.2, 1)
  ira14:i = random:i(0.2, 1)
  ira15:i = random:i(0.2, 1)
  ira16:i = random:i(0.2, 1)

  ira17:i = random:i(0.2, 1)
  ira18:i = random:i(0.2, 1)
  ira19:i = random:i(0.2, 1)
  ira20:i = random:i(0.2, 1)
  ira21:i = random:i(0.2, 1)
  ira22:i = random:i(0.2, 1)
  ira23:i = random:i(0.2, 1)
  ira24:i = random:i(0.2, 1)
  ira25:i = random:i(0.2, 1)
  ira26:i = random:i(0.2, 1)
  ira27:i = random:i(0.2, 1)
  ira28:i = random:i(0.2, 1)
  ira29:i = random:i(0.2, 1)
  ira30:i = random:i(0.2, 1)
  ira31:i = random:i(0.2, 1)
  ira32:i = random:i(0.2, 1)

  kra2:k = rspline:k(0, amp * rampd, ira2 * rampf, ira2 * rampf)
  kra3:k = rspline:k(0, amp * rampd, ira3 * rampf, ira3 * rampf)
  kra4:k = rspline:k(0, amp * rampd, ira4 * rampf, ira4 * rampf)
  kra5:k = rspline:k(0, amp * rampd, ira5 * rampf, ira5 * rampf)
  kra6:k = rspline:k(0, amp * rampd, ira6 * rampf, ira6 * rampf)
  kra7:k = rspline:k(0, amp * rampd, ira7 * rampf, ira7 * rampf)
  kra8:k = rspline:k(0, amp * rampd, ira8 * rampf, ira8 * rampf)
  kra9:k = rspline:k(0, amp * rampd, ira9 * rampf, ira9 * rampf)
  kra10:k = rspline:k(0, amp * rampd, ira10 * rampf, ira10 * rampf)
  kra11:k = rspline:k(0, amp * rampd, ira11 * rampf, ira11 * rampf)
  kra12:k = rspline:k(0, amp * rampd, ira12 * rampf, ira12 * rampf)
  kra13:k = rspline:k(0, amp * rampd, ira13 * rampf, ira13 * rampf)
  kra14:k = rspline:k(0, amp * rampd, ira14 * rampf, ira14 * rampf)
  kra15:k = rspline:k(0, amp * rampd, ira15 * rampf, ira15 * rampf)
  kra16:k = rspline:k(0, amp * rampd, ira16 * rampf, ira16 * rampf)

  kra17:k = rspline:k(0, amp * rampd, ira17 * rampf, ira17 * rampf)
  kra18:k = rspline:k(0, amp * rampd, ira18 * rampf, ira18 * rampf)
  kra19:k = rspline:k(0, amp * rampd, ira19 * rampf, ira19 * rampf)
  kra20:k = rspline:k(0, amp * rampd, ira20 * rampf, ira20 * rampf)
  kra21:k = rspline:k(0, amp * rampd, ira21 * rampf, ira21 * rampf)
  kra22:k = rspline:k(0, amp * rampd, ira22 * rampf, ira22 * rampf)
  kra23:k = rspline:k(0, amp * rampd, ira23 * rampf, ira23 * rampf)
  kra24:k = rspline:k(0, amp * rampd, ira24 * rampf, ira24 * rampf)
  kra25:k = rspline:k(0, amp * rampd, ira25 * rampf, ira25 * rampf)
  kra26:k = rspline:k(0, amp * rampd, ira26 * rampf, ira26 * rampf)
  kra27:k = rspline:k(0, amp * rampd, ira27 * rampf, ira27 * rampf)
  kra28:k = rspline:k(0, amp * rampd, ira28 * rampf, ira28 * rampf)
  kra29:k = rspline:k(0, amp * rampd, ira29 * rampf, ira29 * rampf)
  kra30:k = rspline:k(0, amp * rampd, ira30 * rampf, ira30 * rampf)
  kra31:k = rspline:k(0, amp * rampd, ira31 * rampf, ira31 * rampf)
  kra32:k = rspline:k(0, amp * rampd, ira32 * rampf, ira32 * rampf)

  // tremolo
  ka1:k = (trem + amp) * saw1
  a1a:k = (trem2 + amp) * saw1
  ka2:k = (kra2 + trem2 + amp) * saw2
  ka3:k = (kra3 + trem + amp) * saw3
  ka4:k = (kra4 + trem2 + amp) * saw4
  ka5:k = (kra5 + trem + amp) * saw5
  ka6:k = (kra6 + trem2 + amp) * saw6
  ka7:k = (kra7 + trem + amp) * saw7
  ka8:k = (kra8 + trem2 + amp) * saw8
  ka9:k = (kra9 + trem + amp) * saw9
  a10:k = (kra10 + trem2 + amp) * saw10
  a11:k = (kra11 + trem + amp) * saw11
  a12:k = (kra12 + trem2 + amp) * saw12
  a13:k = (kra13 + trem + amp) * saw13
  a14:k = (kra14 + trem2 + amp) * saw14
  a15:k = (kra15 + trem + amp) * saw15
  a16:k = (kra16 + trem2 + amp) * saw16

  a17:k = (kra17 + trem + amp) * saw17
  a18:k = (kra18 + trem2 + amp) * saw18
  a19:k = (kra19 + trem + amp) * saw19
  a20:k = (kra20 + trem2 + amp) * saw20
  a21:k = (kra21 + trem + amp) * saw21
  a22:k = (kra22 + trem2 + amp) * saw22
  a23:k = (kra23 + trem + amp) * saw23
  a24:k = (kra24 + trem2 + amp) * saw24
  a25:k = (kra25 + trem + amp) * saw25
  a26:k = (kra26 + trem2 + amp) * saw26
  a27:k = (kra27 + trem + amp) * saw27
  a28:k = (kra28 + trem2 + amp) * saw28
  a29:k = (kra29 + trem + amp) * saw29
  a30:k = (kra30 + trem2 + amp) * saw30
  a31:k = (kra31 + trem + amp) * saw31
  a32:k = (kra32 + trem2 + amp) * saw32

  // pitch factor
  pitch2:k = ipitch + plus
  pitch3:k = pitch2 + plus
  pitch4:k = pitch3 + plus
  pitch5:k = pitch4 + plus
  pitch6:k = pitch5 + plus
  pitch7:k = pitch6 + plus
  pitch8:k = pitch7 + plus
  pitch9:k = pitch8 + plus
  pitch10:k = pitch9 + plus
  pitch11:k = pitch10 + plus
  pitch12:k = pitch11 + plus
  pitch13:k = pitch12 + plus
  pitch14:k = pitch13 + plus
  pitch15:k = pitch14 + plus
  pitch16:k = pitch15 + plus

  pitch17:k = pitch16 + plus
  pitch18:k = pitch17 + plus
  pitch19:k = pitch18 + plus
  pitch20:k = pitch19 + plus
  pitch21:k = pitch20 + plus
  pitch22:k = pitch21 + plus
  pitch23:k = pitch22 + plus
  pitch24:k = pitch23 + plus
  pitch25:k = pitch24 + plus
  pitch26:k = pitch25 + plus
  pitch27:k = pitch26 + plus
  pitch28:k = pitch27 + plus
  pitch29:k = pitch28 + plus
  pitch30:k = pitch29 + plus
  pitch31:k = pitch30 + plus
  pitch32:k = pitch31 + plus

  itable:i = 10
  // table content is an exponential segment from 0 to 1
  factor1:k = tablei:k(factor, itable)
  factor2:k = tablei:k(factor + 1, itable)
  factor3:k = tablei:k(factor + 2, itable)
  factor4:k = tablei:k(factor + 3, itable)
  factor5:k = tablei:k(factor + 4, itable)
  factor6:k = tablei:k(factor + 5, itable)
  factor7:k = tablei:k(factor + 6, itable)
  factor8:k = tablei:k(factor + 7, itable)
  factor9:k = tablei:k(factor + 8, itable)
  factor10:k = tablei:k(factor + 9, itable)
  factor11:k = tablei:k(factor + 10, itable)
  factor12:k = tablei:k(factor + 11, itable)
  factor13:k = tablei:k(factor + 12, itable)
  factor14:k = tablei:k(factor + 13, itable)
  factor15:k = tablei:k(factor + 14, itable)
  factor16:k = tablei:k(factor + 15, itable)

  factor17:k = tablei:k(factor + 16, itable)
  factor18:k = tablei:k(factor + 17, itable)
  factor19:k = tablei:k(factor + 18, itable)
  factor20:k = tablei:k(factor + 19, itable)
  factor21:k = tablei:k(factor + 20, itable)
  factor22:k = tablei:k(factor + 21, itable)
  factor23:k = tablei:k(factor + 22, itable)
  factor24:k = tablei:k(factor + 23, itable)
  factor25:k = tablei:k(factor + 24, itable)
  factor26:k = tablei:k(factor + 25, itable)
  factor27:k = tablei:k(factor + 26, itable)
  factor28:k = tablei:k(factor + 27, itable)
  factor29:k = tablei:k(factor + 28, itable)
  factor30:k = tablei:k(factor + 29, itable)
  factor31:k = tablei:k(factor + 30, itable)
  factor32:k = tablei:k(factor + 31, itable)

  // freq variation
  rf2:k = randi:k(pitch2 * factor2, rff, 0)
  rf3:k = randi:k(pitch3 * factor3, rff, 0)
  rf4:k = randi:k(pitch4 * factor4, rff, 0)
  rf5:k = randi:k(pitch5 * factor5, rff, 0)
  rf6:k = randi:k(pitch6 * factor6, rff, 0)
  rf7:k = randi:k(pitch7 * factor7, rff, 0)
  rf8:k = randi:k(pitch8 * factor8, rff, 0)
  rf9:k = randi:k(pitch9 * factor9, rff, 0)
  rf10:k = randi:k(pitch10 * factor10, rff, 0)
  rf11:k = randi:k(pitch11 * factor11, rff, 0)
  rf12:k = randi:k(pitch12 * factor12, rff, 0)
  rf13:k = randi:k(pitch13 * factor13, rff, 0)
  rf14:k = randi:k(pitch14 * factor14, rff, 0)
  rf15:k = randi:k(pitch15 * factor15, rff, 0)
  rf16:k = randi:k(pitch16 * factor16, rff, 0)

  rf17:k = randi:k(pitch17 * factor17, rff, 0)
  rf18:k = randi:k(pitch18 * factor18, rff, 0)
  rf19:k = randi:k(pitch19 * factor19, rff, 0)
  rf20:k = randi:k(pitch20 * factor20, rff, 0)
  rf21:k = randi:k(pitch21 * factor21, rff, 0)
  rf22:k = randi:k(pitch22 * factor22, rff, 0)
  rf23:k = randi:k(pitch23 * factor23, rff, 0)
  rf24:k = randi:k(pitch24 * factor24, rff, 0)
  rf25:k = randi:k(pitch25 * factor25, rff, 0)
  rf26:k = randi:k(pitch26 * factor26, rff, 0)
  rf27:k = randi:k(pitch27 * factor27, rff, 0)
  rf28:k = randi:k(pitch28 * factor28, rff, 0)
  rf29:k = randi:k(pitch29 * factor29, rff, 0)
  rf30:k = randi:k(pitch30 * factor30, rff, 0)
  rf31:k = randi:k(pitch31 * factor31, rff, 0)
  rf32:k = randi:k(pitch32 * factor32, rff, 0)

freqcont:
  af2:a = pitch2 + rf2
  af3:a = pitch3 + rf3
  af4:a = pitch4 + rf4
  af5:a = pitch5 + rf5
  af6:a = pitch6 + rf6
  af7:a = pitch7 + rf7
  af8:a = pitch8 + rf8
  af9:a = pitch9 + rf9
  f10:a = pitch10 + rf10
  f11:a = pitch11 + rf11
  f12:a = pitch12 + rf12
  f13:a = pitch13 + rf13
  f14:a = pitch14 + rf14
  f15:a = pitch15 + rf15
  f16:a = pitch16 + rf16

  f17:a = pitch17 + rf17
  f18:a = pitch18 + rf18
  f19:a = pitch19 + rf19
  f20:a = pitch20 + rf20
  f21:a = pitch21 + rf21
  f22:a = pitch22 + rf22
  f23:a = pitch23 + rf23
  f24:a = pitch24 + rf24
  f25:a = pitch25 + rf25
  f26:a = pitch26 + rf26
  f27:a = pitch27 + rf27
  f28:a = pitch28 + rf28
  f29:a = pitch29 + rf29
  f30:a = pitch30 + rf30
  f31:a = pitch31 + rf31
  f32:a = pitch32 + rf32

  sig1:a = oscili:a(ka1, ipitch, 1)
  sig1a:a = oscili:a(a1a, ipitch, 1)
  sig2:a = oscili:a(ka2, af2, 2)
  sig3:a = oscili:a(ka3, af3, 2)
  sig4:a = oscili:a(ka4, af4, 2)
  sig5:a = oscili:a(ka5, af5, 2)
  sig6:a = oscili:a(ka6, af6, 2)
  sig7:a = oscili:a(ka7, af7, 2)
  sig8:a = oscili:a(ka8, af8, 2)
  sig9:a = oscili:a(ka9, af9, 2)
  sig10:a = oscili:a(a10, f10, 2)
  sig11:a = oscili:a(a11, f11, 2)
  sig12:a = oscili:a(a12, f12, 2)
  sig13:a = oscili:a(a13, f13, 2)
  sig14:a = oscili:a(a14, f14, 2)
  sig15:a = oscili:a(a15, f15, 2)
  sig16:a = oscili:a(a16, f16, 2)

  sig17:a = oscili:a(a17, f17, 2)
  sig18:a = oscili:a(a18, f18, 2)
  sig19:a = oscili:a(a19, f19, 2)
  sig20:a = oscili:a(a20, f20, 2)
  sig21:a = oscili:a(a21, f21, 2)
  sig22:a = oscili:a(a22, f22, 2)
  sig23:a = oscili:a(a23, f23, 2)
  sig24:a = oscili:a(a24, f24, 2)
  sig25:a = oscili:a(a25, f25, 2)
  sig26:a = oscili:a(a26, f26, 2)
  sig27:a = oscili:a(a27, f27, 2)
  sig28:a = oscili:a(a28, f28, 2)
  sig29:a = oscili:a(a29, f29, 2)
  sig30:a = oscili:a(a30, f30, 2)
  sig31:a = oscili:a(a31, f31, 2)
  sig32:a = oscili:a(a32, f32, 2)

  sum1:a = sum:a(sig1 * 0.25, sig3, sig5, sig7, sig9, sig11, sig13, sig15, sig17, sig19, sig21, sig23, sig25, sig27, sig29, sig31)
  sum2:a = sum:a(-sig1a * 0.25, sig2, sig4, sig6, sig8, sig10, sig12, sig14, sig16, sig18, sig20, sig22, sig24, sig26, sig28, sig30, sig32)

  // reverb
  ar1:a, ar2:a reverbsc sum1 * 0.32, sum2 * 0.32, revamp, srate * 0.5, srate, 0.7

  // output
  outs ((sum1 + ar2) / 32768)*0.603, ((sum2 + ar1) / 32768)*0.603

endin
</CsInstruments>
<CsScore>
i 10 0 120
</CsScore>
</CsoundSynthesizer>
