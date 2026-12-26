<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen09-partials-modern.csd: GEN09: Any Partial You Like
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32, 9, 1, 0, 0)
Tab2@global:i = ftgen(2, 0, 64, 9, 1, 0, 0)
Tab3@global:i = ftgen(3, 0, 128, 9, 1, 0, 0)
Tab4@global:i = ftgen(4, 0, 256, 9, 1, 0, 0)
Tab5@global:i = ftgen(5, 0, 512, 9, 1, 0, 0)
Tab6@global:i = ftgen(6, 0, 1024, 9, 1, 0, 0)
Tab7@global:i = ftgen(7, 0, 2048, 9, 1, 0, 0)
Tab8@global:i = ftgen(8, 0, 4096, 9, 1, 0, 0)
Tab9@global:i = ftgen(9, 0, 8192, 9, 1, 0, 0)

gcos@global:i = ftgen(0, 0, 4096, 11, 1) // cosine wave (used by the lfos)
geqffn@global:i = ftgen(0, 0, 4097, 7, -1, 4096, 1)
geqlfn@global:i = ftgen(0, 0, 4097, 7, -1, 4096, 1)
geqqfn@global:i = ftgen(0, 0, 4097, 7, -1, 4096, 1)

instr 1
  // read in widgets
  gpn1@global:k init 1      // Partial numbers: 1, 1 to 200
  gpn2@global:k init 2      // Partial numbers: 2, 1 to 200
  gpn3@global:k init 3      // Partial numbers: 3, 1 to 200
  gpn4@global:k init 4      // Partial numbers: 4, 1 to 200
  gpn5@global:k init 5      // Partial numbers: 5, 1 to 200
  gpn6@global:k init 6      // Partial numbers: 6, 1 to 200
  gpn7@global:k init 7      // Partial numbers: 7, 1 to 200
  gpn8@global:k init 8      // Partial numbers: 8, 1 to 200

  gstr1@global:k init 1     // Strengths: 1, 0 to 1
  gstr2@global:k init 0.5   // Strengths: 2, 0 to 1
  gstr3@global:k init 0.3   // Strengths: 3, 0 to 1
  gstr4@global:k init 0.25  // Strengths: 4, 0 to 1
  gstr5@global:k init 0.2   // Strengths: 5, 0 to 1
  gstr6@global:k init 0.16  // Strengths: 6, 0 to 1
  gstr7@global:k init 0.14287 // Strengths: 7, 0 to 1
  gstr8@global:k init 0.125 // Strengths: 8, 0 to 1

  gmute1@global:k init 0    // Mutes: 1
  gmute2@global:k init 0    // Mutes: 2
  gmute3@global:k init 0    // Mutes: 3
  gmute4@global:k init 0    // Mutes: 4
  gmute5@global:k init 0    // Mutes: 5
  gmute6@global:k init 0    // Mutes: 6
  gmute7@global:k init 0    // Mutes: 7
  gmute8@global:k init 0    // Mutes: 8

  gsolo1@global:k init 0    // Solos: 1
  gsolo2@global:k init 0    // Solos: 2
  gsolo3@global:k init 0    // Solos: 3
  gsolo4@global:k init 0    // Solos: 4
  gsolo5@global:k init 0    // Solos: 5
  gsolo6@global:k init 0    // Solos: 6
  gsolo7@global:k init 0    // Solos: 7
  gsolo8@global:k init 0    // Solos: 8

  SoloSum:k = gsolo1 + gsolo2 + gsolo3 + gsolo4 + gsolo5 + gsolo6 + gsolo7 + gsolo8

  if gsolo1 == 1 then
  status1:k = 1
  elseif SoloSum > 0 then
  status1 = 0
  else
  status1 = (1 - gmute1)
  endif
  if gsolo2 == 1 then
  status2:k = 1
  elseif SoloSum > 0 then
  status2 = 0
  else
  status2 = (1 - gmute2)
  endif
  if gsolo3 == 1 then
  status3:k = 1
  elseif SoloSum > 0 then
  status3 = 0
  else
  status3 = (1 - gmute3)
  endif
  if gsolo4 == 1 then
  status4:k = 1
  elseif SoloSum > 0 then
  status4 = 0
  else
  status4 = (1 - gmute4)
  endif
  if gsolo5 == 1 then
  status5:k = 1
  elseif SoloSum > 0 then
  status5 = 0
  else
  status5 = (1 - gmute5)
  endif
  if gsolo6 == 1 then
  status6:k = 1
  elseif SoloSum > 0 then
  status6 = 0
  else
  status6 = (1 - gmute6)
  endif
  if gsolo7 == 1 then
  status7:k = 1
  elseif SoloSum > 0 then
  status7 = 0
  else
  status7 = (1 - gmute7)
  endif
  if gsolo8 == 1 then
  status8:k = 1
  elseif SoloSum > 0 then
  status8 = 0
  else
  status8 = (1 - gmute8)
  endif

  gph1@global:k init 0      // Phases: 1, 0 to 360
  gph2@global:k init 0      // Phases: 2, 0 to 360
  gph3@global:k init 0      // Phases: 3, 0 to 360
  gph4@global:k init 0      // Phases: 4, 0 to 360
  gph5@global:k init 0      // Phases: 5, 0 to 360
  gph6@global:k init 0      // Phases: 6, 0 to 360
  gph7@global:k init 0      // Phases: 7, 0 to 360
  gph8@global:k init 0      // Phases: 8, 0 to 360

  gbase@global:k init 1     // Base, 0 to 200
  gint@global:k init 2      // Int, 0 to 200
  gopcode@global:k init 3   // opcode

  // if any of the variables in the input list are changed, a momentary '1' trigger is generated at the output. This trigger is used to update function tables.
  trig:k = changed(gpn1, gpn2, gpn3, gpn4, gpn5, gpn6, gpn7, gpn8, gstr1, gstr2, gstr3, gstr4, gstr5, gstr6, gstr7, gstr8, status1, status2, status3, status4, status5, status6, status7, status8, gph1, gph2, gph3, gph4, gph5, gph6, gph7, gph8, gbase, gint)

  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:
  // Update function tables.
  gi1@global:i = ftgen(1, 0, 32, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi2@global:i = ftgen(2, 0, 64, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi3@global:i = ftgen(3, 0, 128, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi4@global:i = ftgen(4, 0, 256, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi5@global:i = ftgen(5, 0, 512, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi6@global:i = ftgen(6, 0, 1024, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi7@global:i = ftgen(7, 0, 2048, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi8@global:i = ftgen(8, 0, 4096, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  gi9@global:i = ftgen(9, 0, 8192, 9, i(gbase) + i(gpn1), i(gstr1) * i(status1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2) * i(status2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3) * i(status3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4) * i(status4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5) * i(status5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6) * i(status6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7) * i(status7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8) * i(status8), i(gph8))
  rireturn
  if trig == 1 then
  chnset "tablenumber(8)", "table" // update table display
  endif
  // update "P.N.1-8" (partial numbers) value display boxes.
  chnset i(gbase) + i(gpn1), "pn1_out"
  chnset i(gbase) + i(gpn2) + i(gint), "pn2_out"
  chnset i(gbase) + i(gpn3) + (i(gint) * 2), "pn3_out"
  chnset i(gbase) + i(gpn4) + (i(gint) * 3), "pn4_out"
  chnset i(gbase) + i(gpn5) + (i(gint) * 4), "pn5_out"
  chnset i(gbase) + i(gpn6) + (i(gint) * 5), "pn6_out"
  chnset i(gbase) + i(gpn7) + (i(gint) * 6), "pn7_out"
  chnset i(gbase) + i(gpn8) + (i(gint) * 7), "pn8_out"
  gscal@global:k = min:k(gbase + gpn1, gbase + gpn2, gbase + gpn3, gbase + gpn4, gbase + gpn5, gbase + gpn6, gbase + gpn7, gbase + gpn8)
  rireturn

  export:k init 0           // Export
  trig = changed(export)
  schedkwhen trig, 0, 0, 4, 0, 0.01

  gtabsize@global:k init 9  // init pass value for gktabsize
endin

instr 3                     // sound producing instrument

  gtabsize init 9           // tabsize

  cps:i = cpsmidinn(p4)     // CPS from midi note played
  amp:i = 0.3 * p5 / 127    // amplitude from midi note velocity
  ifn:i = i(gtabsize)       // function table to be used by the oscillator. This will be dependent upon tables size selected.

  kvoices:k init 8          // Voices, 1 to 20
  trig:k = changed(kvoices)
  if trig == 1 then
  reinit update
  endif
update:
  ivoices:i = i(kvoices)
  scal:i = i(gscal)
  env:a = linsegr:a(0, 0.01, 1, 0.1, 0) // amplitude envelope to prevent clicks

  if ivoices == 1 then
  if gopcode == 1 then      // if option 1 is selected by the "Opcode" combo box...
  sig:a = oscil:a(amp, cps / gscal, ifn) // use oscil
  elseif gopcode == 2 then  // if option 2 is selected by the "Opcode" combo box...
  sig = oscili:a(amp, cps / gscal, ifn) // use oscili
  elseif gopcode == 3 then  // if option 3 is selected by the "Opcode" combo box...
  sig = poscil:a(amp, cps / gscal, ifn) // use poscil
  endif                     // end of conditional
  sig = sig * env           // apply envelope
  outs sig * 2.5, sig * 2.5
  else
  wave:k init ifn
  spread:k init 0.05        // Spread, 0 to 1
  speed:k init 1.5          // Speed, 0 to 100
  // output opcode  CPS  | amd  |    fmd    |  pmd  | overlaps   | seed | L1MINF  | L1MAXF  | L2MINF  | L2MAXF  | lfomode | eqminf  | eqmaxf | eqminl | eqmaxl | eqminq | eqmaxq  | eqmode | kfn  | L1FN | L2FN | eqffn  | eqlf   |  eqqfn |  tabl  | outfn
  aL:a = oscbnk(cps / (gscal), 0, 0, spread, ivoices, rnd(1), 0, speed, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, wave, gcos, gcos, geqffn, geqlfn, geqqfn)
  aR:a = oscbnk(cps / (gscal), 0, 0, -spread, ivoices, rnd(1), 0, -speed, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, wave, gcos, gcos, geqffn, geqlfn, geqqfn)
  aL = (aL * env * amp) / (ivoices^0.5) // apply envelope
  aR = (aR * env * amp) / (ivoices^0.5) // apply envelope
  outs aL * 2.5, aR * 2.5
  endif
endin

instr 4
  ifn:i = 8                 // tabsize
  size:i = ftlen(ifn)
  fprints "GEN09Table.txt", "giGEN09wave ftgen 0, 0, %d, 9, %d, %f, %f, %d, %f, %f, %d, %f, %f, %d, %f, %f, %d, %f, %f, %d, %f, %f, %d, %f, %f, %d, %f, %f", size, i(gbase) + i(gpn1), i(gstr1), i(gph1), i(gbase) + i(gpn2) + i(gint), i(gstr2), i(gph2), i(gbase) + i(gpn3) + (i(gint) * 2), i(gstr3), i(gph3), i(gbase) + i(gpn4) + (i(gint) * 3), i(gstr4), i(gph4), i(gbase) + i(gpn5) + (i(gint) * 4), i(gstr5), i(gph5), i(gbase) + i(gpn6) + (i(gint) * 5), i(gstr6), i(gph6), i(gbase) + i(gpn7) + (i(gint) * 6), i(gstr7), i(gph7), i(gbase) + i(gpn8) + (i(gint) * 7), i(gstr8), i(gph8)

endin
</CsInstruments>
<CsScore>
// create the function tables
// play instrument 1 for 1 hour
i 1 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
