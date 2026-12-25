<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-grain-train-modern.csd: A Train of Pulses that Accelerates
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 5, .001, 512, 1, 1, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 512, 0, 1, 0)

// model timout orchestra
// p3 = overall duration
// p4 = amplitude factor
// p5 = soundin file number
// p6 = skiptime
// p7 = minimum CPS value for repetition
// p8 = maximum CPS value for repetition
// p9 = function number for change in repetition rate
// p10= rise time  for individual iteration
// p11= decay time  for individual iteration
// p12= overall rise time (or crescendo time)
// p13= overall decay time (or decrescendo time)
// p14= default duration of each iteration

instr 1
  base:i = p7
  change:i = p8 - p7
  cps:k = oscil1i(0.0, change, p3, p9)
  kdur:k = 1 / (cps + base)
  idur:i = 0
reset:
  timout 0.0, idur, contin
  idur = i(kdur)
  reinit reset
contin:
  duron:i = (p14 > idur ? idur : p14)
  rise:i = (p10 + p11 > duron ? duron * 0.5 : p10)
  decay:i = (p10 + p11 > duron ? duron * 0.5 : p11)
  ksig:k = envlpx:k(p4, rise, duron, decay, 2, 1, 0.01)

  rireturn

  snd:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  kbw:k = 3200 + (6400 * ksig)
  flt:a = reson(snd, 1000, kbw, 1)
  asig:a = flt * ksig
  env:a = envlpx:a(asig, p12, p3, p13, 2, 1, 0.01)
  outall env * 0.43
endin
</CsInstruments>
<CsScore>
// TIMOUT ORCHESTRA
// p3 = overall duration
// p4 = amplitude factor
// p5 = soundin file number
// p6 = skiptime
// p7 = minimum cps value for repetition
// p8 = maximum cps value for repetition
// p9 = function number for change in repetition rate
//        p10= rise time  for individual iteration
//        p11= decay time  for individual iteration
// p12= overall rise time (or crescendo time)
// p13= overall decay time (or decrescendo time)
// p14= default duration of each iteration
// instrument cards
i 1 0.00 10 2 5 0.00 4 12 2 .004 .014 1.00 .05 .023
s
i 1 0.00 10 2 5 0.00 8 24 3 .004 .008 0.5 .99 .10
</CsScore>
</CsoundSynthesizer>
