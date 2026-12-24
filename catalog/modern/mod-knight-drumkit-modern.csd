<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-knight-drumkit-modern.csd: A Drum Kit That Breaks
// Richard Knight. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)  // Sawtooth
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, .111)  // Square
Tab4@global:i = ftgen(4, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1)  // Pulse

// general globals
zakinit 4, 1
seed 0
gpump@global:k init 0

// chords to be used
ginotes1@global:i[] = fillarray:i(440, 493.88, 587.33, 659.25, 698.46, 830.61)
ginotes2@global:i[] = fillarray:i(493.88, 554.37, 587.33, 698.46, 783.99)

// chorus udo by bhob rainey
opcode ensembleChorus, aa, akkkkiip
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

// glitch subsequencer A1
instr 1
  istart:i = 0
  while istart < p3 do
  dur:i = random:i(p3 * 0.005, p3 * 0.1)
  prtc:i = random:i(20, 1000)
  event_i "i", 10, istart, dur, prtc * 0.0001
  dur2:i = random:i(dur * 1.1, dur * 2)
  istart = istart + dur2
  od
endin

// glitch subsequencer A2
instr 10
  istart:i = 0
  // ifreq = 880;random 300, 1000
  irand:i = random:i(1, 10)
  freq:i = 110 * irand
  wav:i = random:i(1, 4)
  while istart < p3 do
  event_i "i", 100, istart, p4, freq, wav
  istart = istart + p4 * 0.5

  od
endin

// glitch tone
instr 100
  freqshift1:i = random:i(-3, 3)
  freqshift2:i = random:i(-3, 3)
  k1:k = linseg:k(1, 0.01, 0)
  null:i = p5                               // just to supress warning
  a1:a = oscil:a(2500, p4, 1)               // p5
  a2:a = oscil:a(2500, p4 + freqshift1, 1)  // p5
  a3:a = oscil:a(2500, p4 + freqshift2, 1)  // p5
  rf1:i = random:i(300, 16000)
  rf2:i = random:i(300, 16000)
  aL:a = (a1 * k1) + (a2 * k1 * 0.7)
  aR:a = (a1 * k1) + (a3 * k1 * 0.7)
  aL = butterlp(aL, rf1)
  aR = butterlp(aR, rf2)
  zawm aL, 1
  zawm aR, 2
endin

// blip tone
instr 101
  freqshift1:i = random:i(-10, 10)
  freqshift2:i = random:i(-10, 10)
  k1:k = linseg:k(0, p3 * 0.3, 1, p3 * 0.4, 1, p3 * 0.3, 0)
  a1:a = oscil:a(1000, p4, p5)
  a2:a = oscil:a(1000, p4 + freqshift1, p5)
  a3:a = oscil:a(1000, p4 + freqshift2, p5)
  zawm (a1 * k1) + (a2 * k1 * 0.7), 1
  zawm (a1 * k1) + (a3 * k1 * 0.7), 2
endin

// glitch subsequencer B1
instr 2
  istart:i = 0
  while istart < p3 do
  event_i "i", 100, istart, 0.01, p4, p5
  istart = istart + 0.05
  od
endin

// master outputs
instr 800
  aL:a = zar(3)
  aR:a = zar(4)
  // aL compress aL, aL, -1, 30, 60, 1.2, 0.1, 0.01, 0.01
  // aR compress aR, aR, -1, 30, 60, 1.2, 0.1, 0.01, 0.01
  outs (aL * 0.9) / 37236, (aR * 0.9) / 37236
  zacl 3, 4
endin

// regular output
instr 801
  aL:a = zar(1)
  aR:a = zar(2)
  zawm aL, 3
  zawm aR, 4
  zacl 1, 2
endin

// reversey output
instr 802
  aL:a = zar(1)
  aR:a = zar(2)
  a1L:a, recL:k sndloop aL, -1, 1, 1, 0.5
  a1R:a, recR:k sndloop aR, -1, 1, 1, 0.5
  zawm a1L, 3
  zawm a1R, 4
  zacl 1, 2
endin

// delay feedback out
instr 803
  aL:a = zar(1)
  aR:a = zar(2)
  div:i = 0.25                              // 0.0625
  amp:k = linseg:k(1, div, 0, p3 - div, 0)
  apL:a = aL * amp
  apR:a = aR * amp
  adL:a init 0
  adR:a init 0
  adL = delay(apL + (adL * 0.8), div)
  adR = delay(apR + (adR * 0.8), div)
  zawm apL + adL, 3
  zawm apR + adR, 4
  zacl 1, 2
endin

// kick
instr 901
  kax:k = linseg:k(300, p3 * 0.05, 100, p3 * 0.1, 40, p3 * 0.8, 20)
  env:k = linseg:k(1, p3 * 0.2, 0.6, p3 * 0.2, 0.4, p3 * 0.2, 0.1, p3 * 0.2, 0)
  pit:k = linseg:k(500, p3 * 0.2, 100, p3 * 0.4, 40, p3 * 0.2, 30, p3 * 0.2, 20)
  a2:a = oscil:a(8500, pit * 0.35, 1)
  a3:a = oscil:a(9500, pit * 0.2, 1)
  an:a = noise(3000, -0.1)
  ax1:a = oscil:a(300, 400, 1)
  ax2:a = oscil:a(80, 900, 1)
  axenv:k = linseg:k(0.2, p3 * 0.02, 0)
  akx:a = (ax1 * ax2) * axenv

  aout:a = a2 + a3                          // + ax
  gpump = env
  mix:a = p4 * ((aout * env) + akx)
  dist:a = distort(mix, 0.13, 1)
  eq1:a = pareq(dist, 70, 1.5, 2)
  eq2:a = pareq(eq1, 200, 0.7, 0.9)
  aout = pareq(eq2, 5000, 1.8, 0.5)
  zawm aout * 0.7, 1
  zawm aout * 0.7, 2
endin

// clap
instr 902
  k1:k = linseg:k(1, p3 * 0.1, 0, p3 * 0.1, 1, p3 * 0.1, 0, p3 * 0.1, 1, p3 * 0.2, 0, p3 * 0.1, 1, p3 * 0.3, 0)
  a1:a = noise(10000, 0.5)
  a2:a = noise(10000, -0.5)
  a3:a = butterbp(a1, 1000, 1800)
  a4:a = butterbp(a2, 1000, 1800)
  a5:a = pareq(a3, 400, 3.5, 0.5)
  a6:a = pareq(a4, 400, 3.5, 0.5)
  zawm a5 * k1 * 1.5, 1
  zawm a6 * k1 * 1.5, 2
endin

// clap b
instr 9020
  k1:k = linseg:k(1, p3 * 0.1, 0, p3 * 0.1, 1, p3 * 0.1, 0, p3 * 0.1, 1, p3 * 0.2, 0, p3 * 0.1, 1, p3 * 0.3, 0)
  a1:a = noise(10000, 0.1)
  a2:a = noise(10000, -0.1)
  a3:a = butterlp(a1, 1600)
  a4:a = butterlp(a2, 1600)
  a5:a = pareq(a3, 300, 1.5, 0.5)
  a6:a = pareq(a4, 300, 1.5, 0.5)
  zawm a5 * k1 * 1.5, 1
  zawm a6 * k1 * 1.5, 2
endin

// hi hat
instr 903
  freqshift1:i = random:i(9, 11)
  freqshift2:i = random:i(9, 11)
  pt1:k = linseg:k(1, p3 * 0.2, 0.8, p3 * 0.2, 1.2, p3 * 0.2, 0.8, p3 * 0.2, 1.2, p3 * 0.2, 0.8)
  k1:k = line:k(p4, p3, 0)
  a1:a = noise(9000, 0.1)
  a2:a = noise(9000, 0.1)
  a3:a = butterhp(a1, 10000)
  a4:a = butterhp(a2, 10000)
  as1:a = oscil:a(4000, 7000 * (freqshift1 * 0.1) * p5, 1)
  as2:a = oscil:a(4000, 8000 * p5 * pt1, 1)
  as3:a = oscil:a(4000, 12000 * p5 * pt1, 1)
  as4:a = oscil:a(4000, 16000 * (freqshift2 * 0.1) * p5, 1)
  aL:a = a3 + as1 + as3
  aR:a = a4 + as2 + as4
  zawm aL * k1 * 0.93, 1
  zawm aR * k1 * 0.93, 2
endin

// fm bell
instr 904
  rand1:i = random:i(1, 100)
  rand2:i = random:i(1, 100)
  rfreq1:i = random:i(600, 19000)
  rfreq2:i = random:i(600, 19000)
  k1:k = line:k(rand1 * 0.1, p3, rand2 * 0.1)
  k2:k = linseg:k(p5, p3 * 0.4, 0.4, p3 * 0.6, 0)
  a1:a = fmbell(8000, p4, k1, 4, 0, 0, 1, 1, 1, 1, 4)
  a2:a = fmbell(8000, p4, k1, 2, 0, 0, 1, 1, 1, 3, 4)
  a1 = butterlp(a1, rfreq1)
  a2 = butterlp(a2, rfreq2)
  zawm a1 * k2 * 0.9, 1
  zawm a2 * k2 * 0.9, 2
  irand:i = random:i(0, 100)
  if (irand > 80) then
  dur:i = random:i(10, 100)
  event_i "i", 904, dur * 0.005, dur * 0.001, p4 * 2, p5 * 0.5
  endif
endin

// fm rhode
instr 905
  freq:i = random:i(600, 22050)
  rand1:i = random:i(1, 100)
  rand2:i = random:i(1, 100)
  k1:k = line:k(rand1 * 0.1, p3, rand2 * 0.1)
  k2:k = linseg:k(p5, p3 * 0.4, 0.4, p3 * 0.6, 0)
  a1:a = fmrhode(8000, p4, k1, 4, 0, 0, 1, 1, 1, 1, 4)
  a2:a = fmrhode(8000, p4, k1, 2, 0, 0, 1, 1, 1, 3, 4)
  a3:a = butterlp(a1, freq)
  a4:a = butterlp(a2, freq)
  zawm a3 * k2 * 0.5, 1
  zawm a4 * k2 * 0.5, 2
endin

// fm wurlie
instr 906
  freq:i = random:i(600, 4000)
  rand1:i = random:i(1, 100)
  rand2:i = random:i(1, 100)
  k1:k = line:k(rand1 * 0.1, p3, rand2 * 0.1)
  k2:k = linseg:k(p5, p3 * 0.3, 0.2, p3 * 0.7, 0)
  a1:a = fmwurlie(8000, p4, k1, 4, 0, 0, 1, 3, 1, 1, 4)
  a2:a = fmwurlie(8000, p4, k1, 2, 0, 0, 1, 1, 1, 3, 4)
  a3:a = butterlp(a1, freq)
  a4:a = butterlp(a2, freq)
  zawm a3 * k2 * 0.9, 1
  zawm a4 * k2 * 0.9, 2
endin

// filter rhodey
instr 907
  ifn:i = random:i(1, 4)
  kfq:k = oscili:k(0.5, p5, ifn)
  a1:a = fmrhode(8000, p4, 4, 8, 0, 0, 1, 1, 3, 1, 4)
  a2:a = fmrhode(8000, p4, 8, 4, 0, 0, 1, 3, 1, 1, 4)
  a3:a = butterlp(a1, 200 * (kfq + 0.5))
  a4:a = butterlp(a2, 200 * (kfq + 0.5))
  aL:a, aR:a ensembleChorus a3, 0.005, 0.005, 0.1, 0.6, 4, 1

  zawm 0.6 * (aL + a3), 1
  zawm 0.6 * (aR + a4), 2
endin

// bass
instr 908
  k1:k = linseg:k(2.1, p3 * 0.2, 2, p3 * 0.8, 2)
  k2:k = line:k(10, p3, 0)
  iamp:i = random:i(500, 800)
  kamp:k = linseg:k(iamp * 0.001, p3 * 0.1, 0.5, p3 * 0.9, 0)
  aL:a = foscil(8000, p4, 4, k1, k2, 1)
  aR:a = foscil(8000, p4, 3.9, k1, k2, 1)
  aL1:a = pareq(aL, 440, 0.4, 0.7)
  aR1:a = pareq(aR, 440, 0.4, 0.7)
  zawm aL1 * kamp, 1
  zawm aR1 * kamp, 2
endin

// filter rhodey
instr 909
  ifn:i = random:i(1, 4)
  kfq:k = oscili:k(0.5, p5 * 4, ifn)
  kpt:k = line:k(p4, p3, p4 * 1.1)
  a1:a = fmrhode(8000, kpt, 4, 8, 0, 0, 1, 1, 3, 1, 4)
  a2:a = fmrhode(8000, kpt, 8, 4, 0, 0, 1, 3, 1, 1, 4)
  a3:a = butterlp(a1, 200 * (kfq + 0.5))
  a4:a = butterlp(a2, 200 * (kfq + 0.5))
  aL:a, aR:a ensembleChorus a3, 0.005, 0.005, 0.1, 0.6, 4, 1

  zawm 0.8 * (aL + a3), 1
  zawm 0.8 * (aR + a4), 2
endin

// crasher
instr 910
  flt:k = linseg:k(1, p3 * 0.4, 0.1, p3 * 0.6, 0)
  aL:a = noise(900, 0.9)
  aR:a = noise(900, -0.1)
  fq1:k = oscili:k(5, 14000, 2)
  fq2:k = oscili:k(10, 15000, 4)
  aL1:a = butterlp(aL, 22050 * flt)
  aR1:a = butterlp(aR, 22050 * flt)
  amp:k = linseg:k(1, p3 * 0.1, 0.2, p3 * 0.7, 0.05, p3 * 0.2, 0)
  aL = aL1 * fq1 * fq2 * 0.5 * amp
  aR = aR1 * fq1 * fq2 * 0.5 * amp
  aLr:a = comb(aL, 1, 0.12)
  aRr:a = comb(aL, 1, 0.1)

  zawm aL + aLr, 1
  zawm aR + aRr, 2
endin

// stochastic sequencer
instr 999
  pos:i = 0
  seq:i = 0
  even:i = 0
  beatlength:i = 0.125

  // create mixer items
  // master outs
  event_i "i", 800, 0, p3

  // standard mixer
  event_i "i", 801, 0, p3 - 2

  // reverse, delay thing or offbeat kick - last two bars of each section
  irand:i = random:i(0, 100)
  if (irand > 50) then
  event_i "i", 802, p3 - 2, 2
  elseif (irand < 90) then
  event_i "i", 803, p3 - 2, 2
  else
  event_i "i", 801, p3 - 2, 2
  event_i "i", 901, p3 - (beatlength * 2), 0.15, 1
  endif

  // create score items
  pos = 0
  while pos < p3 do

  // arrange the shuffle
  if (seq == 1 || seq == 3) then
  posadj:i = pos + 0.05
  else
  posadj = pos
  endif

  // crasher
  if (pos == 0 && (p4 == 3 || p4 == 4 || p4=5)) then
  event_i "i", 910, posadj, 4
  endif

  // bass
  irand = random:i(0, 100)
  lastbass:i = -1
  if (irand > 70 && (p4 == 3 || p4 == 4 || p4 == 5)) then
  randindex:i = random:i(0, lenarray(ginotes1) - 2)
  freq:i = ginotes1[randindex] * 0.05
  if (freq != lastbass) then                // eh, sounds to be doing it
  event_i "i", 908, posadj, 0.2, freq
  lastbass = freq
  endif
  elseif (seq == 2 && even == 1 && irand > 60) then
  event_i "i", 908, posadj, 0.1, ginotes2[1] * 0.025

  endif

  // kick
  irand = random:i(0, 100)
  if (seq == 0) then
  amp:i = random:i(0, 1000)
  event_i "i", 901, posadj, 0.12, 1
  irand = random:i(0, 100)
  if (irand > 90) then
  event_i "i", 901, posadj + beatlength + 0.05, 0.45, amp * 0.0005
  endif
  endif

  // clap syncop
  irand = random:i(0, 100)
  if (irand > 90 && (seq == 1 || seq == 3)) then
  event_i "i", 9020, posadj, 0.02
  endif

  // clap regular
  if (seq == 0 && even == 1 && p4 >= 3) then
  event_i "i", 902, posadj, 0.05
  endif

  // hat regular
  if (seq == 2) then
  len:i = 0.02
  amp = 0.9
  if (p4 == 3) then
  amp = 0.6
  len = 0.1
  endif
  event_i "i", 903, posadj, len, amp, 1.2
  endif

  // hat
  irand = random:i(0, 100)
  if (irand > 50 && (p4 == 0 || p4 == 1 || p4 == 2)) then
  amp = random:i(0, 1000)
  event_i "i", 903, posadj, 0.00, amp * 0.001, 1
  irand = random:i(0, 100)
  if (irand > 90) then
  event_i "i", 903, posadj + 0.05, 0.01, amp * 0.0008, 1
  endif
  endif

  // triglitch
  irand = random:i(0, 100)
  if (irand > 85 && (p4 == 1 || p4 == 2 || p4 == 4)) then
  dur:i = random:i(10, 100)
  // event_i "i", 10, iposadj, 0.1 ;idur*0.01  ;i1 retrigs
  prtc:i = random:i(20, 1000)
  event_i "i", 10, posadj, dur * 0.001, prtc * 0.0001
  endif

  // tone
  irand = random:i(0, 100)
  if (irand > 75 && (p4 == 0 || p4 == 1 || p4 == 2 || p4 == 5 || p4 == 8)) then
  win:i = random:i(1, 4)
  randindex = random:i(0, lenarray(ginotes1) - 1)
  freq = ginotes1[randindex]
  event_i "i", 100, posadj, 0.2, freq, win
  endif

  // fm rhode onbeat regular
  if (even == 0 && seq=0 && (p4 == 3 || p4 == 5)) then
  iplay:i = 1
  if (p4 == 5) then
  randplay:i = random:i(0, 100)
  if (randplay < 80) then
  iplay = 0
  endif
  endif

  if (iplay == 1) then

  irand = random:i(0, 100)
  if (irand > 20) then
  nst:i = 907
  else
  nst = 909
  endif

  ndex:i = 0
  mod:i = random:i(400, 4000)
  until ndex == lenarray(ginotes2) do
  freq = ginotes2[ndex]
  event_i "i", nst, posadj, 0.5, freq, mod * 0.001
  ndex += 1
  od
  endif
  endif

  // fm rhode
  irand = random:i(0, 100)
  if (irand > 90 && (((seq == 0 || seq == 2) && (p4 == 2 || p4 == 4)) || ((seq == 1 || seq == 3) && (p4 == 3 || p4 == 6)))) then
  dur = random:i(10, 100)
  ndex = 0
  until ndex == lenarray(ginotes1) do
  freq = ginotes1[ndex]
  event_i "i", 905, posadj, dur * 0.001, freq, 1
  ndex += 1
  od
  endif

  // fm rhode off
  irand = random:i(0, 100)
  if (irand > 90 && (seq == 1 || seq == 3) && (p4 == 1 || p4 == 2 || p4 == 6 || p4 == 7)) then
  dur = random:i(10, 100)
  ndex = 0
  until ndex == lenarray(ginotes2) do
  freq = ginotes2[ndex]
  event_i "i", 906, posadj, dur * 0.001, freq, 1
  ndex += 1
  od
  endif

  // bell tone
  irand = random:i(0, 100)
  if (irand > 85 && (seq == 1 || seq == 3) && (p4 == 1 || p4 == 2 || p4 == 4 || p4=7)) then
  dur = random:i(10, 100)
  randindex = random:i(0, lenarray(ginotes1) - 1)
  freq = ginotes1[randindex]
  event_i "i", 904, posadj, dur * 0.001, freq, 1
  endif

  // increment beat position
  pos = pos + beatlength

  // increment beat per bar count or reset
  if (seq == 3) then
  seq = 0
  else
  seq = seq + 1
  endif

  // switch even/odd bar
  if (even == 0 && seq == 0) then
  even = 1
  elseif (even == 1 && seq == 0) then
  even = 0
  endif

  od
endin
</CsInstruments>
<CsScore>
i 999 0  32 0
i 999 32 32 1
</CsScore>
</CsoundSynthesizer>
