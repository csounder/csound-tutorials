<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-adsynt-pair-modern.csd: A Bank of Sines in One Opcode
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label            | width | height | x | y

// switches                                             on | off | type | width | height | x  | y | opcode | ins | starttim | dur p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33
gOnOff@global:k init 1                               // On/Off(MIDI)

// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gOpcode@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x | y

// value display boxes     width | height | x | y

// sliders            min  | max | exp | type | disp   | width | height | x | y
gamp@global:k init 0.1                               // Amplitude, 0 to 1
gfrq@global:k init 300                               // Frequency, 20 to 5000
gmorf@global:k init 0                                // Morph, 0 to 1
gpeak@global:k init 50                               // Peak, 0 to 200
gshift@global:k init 0.5                             // Shift, 0 to 1

// set initial values

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 131072, 10, 1)

// albert clock bell belfast
grtos21@global:i = ftgen(0, 0, -22, -2, 2.043260, 1.482916, 1.000000, 3.328848, 4.761811, 1.477056, 0.612007, 2.661295, 1.002793, 4.023776, 0.254139, 2.043916, 4.032463, 2.659438, 4.775560, 5.500494, 3.331014, 0.809697, 2.391301, 0.254098, 1.901476, 2.366563)
gamps21_1@global:i = ftgen(0, 0, -22, -7, 1, 22, 1)  // flat amplitude response curve
gFiltTab@global:i = ftgen(1, 0, -22, 20, 7, 1, 50)   // kaiser window curve
gTabs4Morf21@global:i = ftgen(0, 0, 2, -2, gamps21_1, gFiltTab)

instr 2
  trig:k = changed(gpeak, gshift)
  if trig == 1 then
  reinit REBUILD_TABLE
  endif
REBUILD_TABLE:
  gPeakTab@global:i = ftgen(1, 0, -22, 20, 7, 1, i(gpeak))
  icount:i = 0
loop:
  // print ftlen(giFiltTab)
  val:i = tablei:i((icount / (ftlen(gFiltTab) - 1)) - 0.5 + i(gshift), gPeakTab, 1, 0, 1) // raw index, no wrap
  tablew val, icount, gFiltTab
  val = table:i(icount, gFiltTab)
  // printf_i "count:%d  val:%f\n", 1, icount, ival
  loop_lt icount, 1, ftlen(gPeakTab), loop

endin

instr 1
  MIDIActiveValue:i = 1                              // if MIDI activated
  MIDIflag:i = 0                                     // if fltk activated

  if gOnOff == 0 && MIDIflag == 0 then
  turnoff
  endif
  amp:k = transeg:k(1, p3, -4, 1)
  if MIDIflag == 0 then
  cps:k = gfrq
  morf:k = gmorf
  else
  cps init cpsmidinn(p4)
  morf init (1 * p5 / 127)
  endif
  wfn:i = gsine
  freqfn:i = grtos21
  cnt:i = ftlen(freqfn)
  MorfTab:i = ftgentmp(0, 0, -ftlen(freqfn), -2, 0)
  trig:k = changed(gpeak, gshift)
  if trig == 1 then
  reinit REINIT_FTMORF
  endif
REINIT_FTMORF:
  ftmorf morf, gTabs4Morf21, MorfTab                 // morph between unscaled spectrum and scaled spectrum
  rireturn
  Env:k = linsegr:k(0, 0.01, 1, 0.05, 0)
  if gOpcode == 0 then
  sig:a = adsynt(gamp * 0.1 * Env, cps, wfn, freqfn, MorfTab, cnt)
  else
  sig = adsynt2(gamp * 0.1 * Env, cps, wfn, freqfn, MorfTab, cnt)
  endif
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 2 0 14

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
