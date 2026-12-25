<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-groovy-arrays-modern.csd: Groovy Arrays
// Joshua Moore. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

gsong@global:i = 1
gverbz@global:k init 0.25
gbpm@global:i = 70

gsample@global:i = ftgen(32, 0, 8, 2, 0)
gi2o1@global:i = ftgen(1, 0, 4096, 10, 0.05, 0.01, 0.01, 0.04, 0.1, 0.41, 0.31)

gi2o2@global:i = ftgen(2, 0, 4096, 10, 0.01, 0.015, 0.2, 0.3, 0.01, 0.01, 0.004)
gi2o3@global:i = ftgen(3, 0, 4096, 10, 0.001, 0.145, 0.151, 0.12, 0.1)
gi4o1@global:i = ftgen(4, 0, 4096, 10, 0.01, 0.25, 0.31, 0.41)
gi4o2@global:i = ftgen(5, 0, 4096, 10, 0.01, 0.5, 0.41)

gkthr@global:k[] = fillarray:k(-91, -92, -74, -74, -74, -74, -74, -74, -74, -74, -74, -74, -74, -74, -74, -74)
gklo@global:k[] = fillarray:k(-11, -19, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6)
gkhi@global:k[] = fillarray:k(-13, -16, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6, -6)
gkrat@global:k[] = fillarray:k(40, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10)
gkatt@global:k[] = fillarray:k(0.01, 0.008, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08)
gkrel@global:k[] = fillarray:k(0.01, 0.008, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08)
gkmkup@global:k[] = fillarray:k(4, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
gseq@global:i = ftgen(20, 0, 8, 2, 2, 1, 3, 5, 7, 2, 6, 4)
instr 1999  // the end
  event_i "e", 0, 30
endin

instr synth1
  ainit:a init 0

  if p6 == 1 then

  apitch:a = linseg:a(cpspch(8), 0.02, cpspch(5))
  seg:a = linseg:a(361, 0.036, 10)
  nois:a = rand:a(seg)
  mod:a = oscil:a(seg, apitch)
  mod2:a = oscil:a(1, apitch + (mod * 2))
  osc1:a = oscil:a(0.52, (apitch + (mod2 * 6)) + nois)
  env:a = madsr:a(0.001, 0.2, 0, 0.001)

  mix1:a = osc1 * env

  chnset mix1, "tr1l"

  aphs:a = phasor:a(60 / gbpm)
  tablew mix1, aphs, 32

  elseif p6 == 2 then

  adust:a = dust:a(1, 500)
  denv:a = linseg:a(1, 0.3, 0)
  osc1 = atone(rand(0.6 + (adust * 0.4)), 1000)
  env = linseg:a(1, 0.001, 0, 0, 1, 0.004, 0, 0, 1, 0.1, 0, 0, 0.1, 0.01, 0.2, 0.14, 0.01, 0.5, 0)
  memb:a = oscil:a(3, 3640 + ((osc1 * env) * 443434))
  env1:a = linseg:a(0.02, 0.1, 0)
  rev:a = reverb(((osc1 * env) + (memb * env1)) * env1, 1)
  env2:a = expseg:a(1, 0.0713, 0.001)
  filt:a = linseg:a(10350, 0.013, 3220, 0.18, 100, 0.1, 6440)
  mix2:a = zdf_2pole(tanh(((osc1 * env) + (memb * env1) + (rev * 0.02)) * 2), filt, 1.5, 0)
  env3:a = adsr:a(0.001, 0.2, 0, 0.001)

  mas3:a = (((mix2 * (env3)) * env2) + (reverb((mix2 * (env3)) * env2, 0.41) * 0.023)) * 2
  mas2:a = dam(mas3, 0.024, 0.4, 0.4, 0, 0)

  chnset mas2 * 0.57, "tr1r"

  elseif p6 == 3 then

  adust = dust:a(1, 30000)
  osc1 = atone(rand(0.41 * p5), 16000)
  env = linseg:a(1, 0.021, 0)
  mix3:a = zdf_2pole(((osc1 * adust) * env), 7500, 5.4, 2)
  chnset mix3, "tr2l"

  endif

endin

instr synth2
  note:i = cps2pch(p4, 12)
  // inote = p4
  amp:i = p5
  lin3:a = madsr:a(0.001, 0.5, 0.015, 0.5)
  lin2:a = linseg:a(1.6, 0.01, 1, 0, 1, 0.13, 0.71)

  lin:a = (lin3 + lin2) * (13 + amp)
  alfo:a = oscil:a(0.2, ((60) / gbpm) / 2, 20)
  lfo1:a = oscil:a(0.5, 61)
  lfo2:a = oscil:a(0.14, 0.5, 2)
  mod2:a = oscil:a((94 * lin2) * (0.4 + amp), note + lfo1, 1)

  mod1:a = oscil:a(27 * amp, (note + lfo1) + mod2, 2)
  filt:a = atonex(mod1, note * 8)
  verbl:a, verbr:a reverbsc filt, filt, 0.8, 8000
  osc1:a = oscil:a(1, note + ((mod2) + verbl) * (0.14 * lin), 3)
  osc2:a = oscil:a(1, note + ((mod2) + verbr) * (0.14 * lin), 3)
  fil:a = atonex(tanh(osc1 * 0.2), note)
  fil1:a = atonex(tanh(osc2 * 0.2), note)

  env:a = madsr:a(0.001, 2.52, 0.03, 0.01)
  mix:a = (fil * env) * 0.34
  mix1:a = (fil1 * env) * 0.34
  chnmix mix, "tr3l"
  chnmix mix1, "tr3r"
endin

instr synth3
  ipitch:i = cps2pch(p4, 12)
  lin:a = linseg:a(2.4, 0.126, 0.6)
  lin1:a = linseg:a(335, 0.02, 0)
  noz:a = rand:a(lin1)
  osc1:a = oscil:a(lin, ipitch)
  oscm:a = pdhalf(osc1, 0.015)

  osc2:a = oscil:a(0.16, (ipitch + (oscm * 45)) + noz)
  env:a = madsr:a(0.001, 0.2, 1, 0.002)
  mix:a = osc2 * env
  chnmix mix, "tr2r"

endin

instr synth4
  note:i = p4
  env1:a = madsr:a(0.01, 0.26, 0.1, 2)
  alfo:a = oscil:a(0.13, (60 / gbpm) * 4)
  lfo1:a = oscil:a(0.3, 5)
  lfo2:a = oscil:a(1, 1)
  osm:a = oscil:a(0.7 + alfo, p4, 5)
  osc:a = oscil:a(1, (p4 + (atonex(osm, note * (lfo2)) * (535 * (0.3 + env1)))) + lfo1, 4)
  oscm:a = atonex(osc, note * 2)

  env:a = madsr:a(0.001, 0.2, 0.72, 0.01)
  mix:a = (oscm * env) * 0.34
  mix1:a = (oscm * env) * 0.34
  chnmix mix, "tr4l"
  chnmix mix1, "tr4r"

endin

instr synth5

endin

instr symth6

endin

instr symth7

endin

instr symth8

endin

instr synth9

endin

instr synth10

endin

instr symth11

endin

instr synth12

endin

instr symth13

endin

instr synth14

endin

instr synth15

endin

instr synth16

endin

instr mixer

  if gsong == 1 then

  gkfco@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gklev@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gkq@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gks@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

  gkfco1@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gklev1@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gkq1@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gks1@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

  gkfco2@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gklev2@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gkq2@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  gks2@global:k[] = fillarray:k(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

  endif

  at1:a = chnget:a("tr1l")
  at2:a = chnget:a("tr1r")
  at3:a = chnget:a("tr2l")
  at4:a = chnget:a("tr2r")
  at5:a = chnget:a("tr3l")
  at6:a = chnget:a("tr3r")
  at7:a = chnget:a("tr4l")
  at8:a = chnget:a("tr4r")
  at9:a = chnget:a("tr5l")
  t10:a = chnget:a("tr5r")
  t11:a = chnget:a("tr6l")
  t12:a = chnget:a("tr6r")
  t13:a = chnget:a("tr7l")
  t14:a = chnget:a("tr7r")
  t15:a = chnget:a("tr8l")
  t16:a = chnget:a("tr8r")
  t17:a = chnget:a("tr9l")
  t18:a = chnget:a("tr9r")
  t19:a = chnget:a("tr10l")
  t20:a = chnget:a("tr10r")
  t21:a = chnget:a("tr11l")
  t22:a = chnget:a("tr11r")
  t23:a = chnget:a("tr12l")
  t24:a = chnget:a("tr12r")
  t25:a = chnget:a("tr13l")
  t26:a = chnget:a("tr13r")
  t27:a = chnget:a("tr14l")
  t28:a = chnget:a("tr14r")
  t29:a = chnget:a("tr15l")
  t30:a = chnget:a("tr15r")
  t31:a = chnget:a("tr16l")
  t32:a = chnget:a("tr16r")

  thr:k = gkthr[0]
  klo:k = gklo[0]
  khi:k = gkhi[0]
  rat:k = gkrat[0]
  att:k = gkatt[0]
  rel:k = gkrel[0]
  thr1:k = gkthr[1]
  lo1:k = gklo[1]
  hi1:k = gkhi[1]
  rat1:k = gkrat[1]
  att1:k = gkatt[1]
  rel1:k = gkrel[1]
  mkup1:k = gkmkup[0]
  mkup2:k = gkmkup[1]
  ainit:a init 1
  comp1l:a = compress2(at1 + at2 + at3, ainit, thr, klo, khi, rat, att, rel, 0.01)
  comp1r:a = compress2(at1 + at2 + at3, ainit, thr, klo, khi, rat, att, rel, 0.01)

  reverbl:a, reverbr:a reverbsc at5, at6, 0.87, 6000
  reverb1l:a, reverb1r:a reverbsc atonex(at7, 240), atonex(at8, 240), 0.93, 14600
  in4ml:a = at7 + (reverb1l * 0.46)
  in4mr:a = at8 + (reverb1r * 0.46)
  bpms:i = 60 / gbpm
  alfo:a = oscil:a(0.001, 2)
  del1:a = vcomb(in4ml, 15, ((bpms / 2) * 1.5) + alfo, bpms)
  del2:a = vcomb(in4mr, 15, ((bpms / 2) * 2.5) + alfo, bpms)
  mixl:a = (comp1l * mkup1) + ((reverbl * gverbz) + at5) + at4 + ((in4ml + (del1 * 0.25)) * 0.5)
  mixr:a = (comp1r * mkup1) + ((reverbr * gverbz) + at6) + at4 + ((in4mr + (del2 * 0.25)) * 0.5)

  compml:a = compress2(mixl, ainit, thr1, lo1, hi1, rat1, att1, rel1, 0.01)
  compmr:a = compress2(mixr, ainit, thr1, lo1, hi1, rat1, att1, rel1, 0.01)

  outs (compml * mkup2) * 0.83, (compmr * mkup2) * 0.83
  chnclear "tr3l"
  chnclear "tr3r"
  chnclear "tr2r"
  chnclear "tr4l"
  chnclear "tr4r"
endin

instr track1

endin

instr track2

endin

instr track3

endin

instr track4

endin

instr track5

endin

instr track6

endin

instr track7

endin

instr track8

endin

instr track9

endin

instr track10

endin

instr track11

endin

instr track12

endin

instr track13

endin

instr track14

endin

instr track15

endin

instr track16

endin

instr clock

  imax:i = 511

  whatever:i = 0
  gnext@global:i = (p5 == imax ? 0 : p5 + 1)
  nxt:i = 60 / gbpm

  ikick:i[] = fillarray:i(1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0)
  schedkwhen ikick[gnext], nxt, 0, 1, 0, nxt * ikick[gnext], 1, 1, 1

  isnare:i[] = fillarray:i(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0)
  schedkwhen isnare[gnext], nxt, 0, 1, 0, nxt, 1, 1, 2

  ihat:i[] = fillarray:i(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)
  ihatv:i[] = fillarray:i(1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 0, 0, 0, 1, 0, 0, 0, 0.2, 1, 1, 1)
  schedkwhen ihat[gnext], nxt, 0, 1, 0, nxt, ihat[gnext], ihatv[gnext], 3

  lim:i = wrap:i(gnext, 0, 32)
  blim:i = wrap:i(gnext, 0, 128)
  iguit:i[] = fillarray:i(0.5 * rnd(1), 0, 0, 0, 0.5 * rnd(1), 0, 0, 0, 0.5 * rnd(1), 0, 0, 0, 0.5 * rnd(1), 0, 0, 0, 0.5 * rnd(1), 0, 0, 0, 0.5 * rnd(1), 0, 0, 0, 0.5 * rnd(1), 0, 0, 0, 0.5 * rnd(1), 0, 0, 0)

  imin:i[] = fillarray:i(0, 0.02, 0.03, 0.05, 0.07, 0.08, 0.1, 1, 1.02, 1.03, 1.05, 1.07, 1.08, 1.1)
  iguitp:i[] = fillarray:i((7 + int(rnd(3) - 1)) + imin[int(rnd(14))], 0, 0, 0, (7 + int(rnd(3) - 1)) + imin[int(rnd(7))], 0, 0, 0, (7 + int(rnd(2) - 1)) + imin[int(rnd(14))], 0, 0, 0, (7 + int(rnd(2) - 1)) + imin[int(rnd(7))], 0, 0, 0, (7 + int(rnd(3) - 1)) + imin[int(rnd(14))], 0, 0, 0, (7 + int(rnd(2) - 1)) + imin[int(rnd(14))], 0, 0, 0, (7 + int(rnd(2) - 1)) + imin[int(rnd(14))], 0, 0, 0, (7 + int(rnd(2) - 1)) + imin[int(rnd(14))], 0, 0, 0)

  iguitv:i[] = fillarray:i(1, 0, 0, 0, 0.15, 0, 0, 0, rnd(1), 0, 0, 0, 0.15, 0, 0, 0, 0.25, 0, 0, 0, 0.75, 0, 0, 0, 0.15, 0, 0, 0, 0.75, 0, 0, 0)

  ipitch:i = iguitp[lim]
  schedkwhen iguit[lim], nxt, 0, 2, 0, nxt * iguit[lim], ipitch, iguitv[lim]

  ibass:i[] = fillarray:i(0.5, 0, 0, 0, 0, 0, 0, 0, 0.5, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

  ibassp:i[] = fillarray:i(5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(12))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(12))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(12))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(7))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(8))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(12))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))], 5 + imin[int(rnd(6))])

  schedkwhen ibass[blim], nxt, 0, 3, 0, nxt * ibass[blim], ibassp[blim]

  schedule "clock", nxt / 16, nxt / 16, nxt / 16, gnext

endin
</CsInstruments>
<CsScore>
i 1999     0 30  // stops after 30 seconds
i "track1" 0 20
i "mixer"  0 36
i "clock"  0 1  0
</CsScore>
</CsoundSynthesizer>
