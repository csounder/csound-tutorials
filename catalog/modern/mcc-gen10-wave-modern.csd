<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen10-wave-modern.csd: GEN10: Add Harmonics
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gwave@global:i = ftgen(1, 0, 4096, 10, 0) // GEN10 generated wave

instr 1
  // read in widgets
  gstr1@global:k init 1   // Strengths: 1, -1 to 1
  gstr2@global:k init 0   // Strengths: 2, -1 to 1
  gstr3@global:k init 0   // Strengths: 3, -1 to 1
  gstr4@global:k init 0   // Strengths: 4, -1 to 1
  gstr5@global:k init 0   // Strengths: 5, -1 to 1
  gstr6@global:k init 0   // Strengths: 6, -1 to 1
  gstr7@global:k init 0   // Strengths: 7, -1 to 1
  gstr8@global:k init 0   // Strengths: 8, -1 to 1

  gmute1@global:k init 0  // Mutes: 1
  gmute2@global:k init 0  // Mutes: 2
  gmute3@global:k init 0  // Mutes: 3
  gmute4@global:k init 0  // Mutes: 4
  gmute5@global:k init 0  // Mutes: 5
  gmute6@global:k init 0  // Mutes: 6
  gmute7@global:k init 0  // Mutes: 7
  gmute8@global:k init 0  // Mutes: 8

  gsolo1@global:k init 0  // Solos: 1
  gsolo2@global:k init 0  // Solos: 2
  gsolo3@global:k init 0  // Solos: 3
  gsolo4@global:k init 0  // Solos: 4
  gsolo5@global:k init 0  // Solos: 5
  gsolo6@global:k init 0  // Solos: 6
  gsolo7@global:k init 0  // Solos: 7
  gsolo8@global:k init 0  // Solos: 8

  SoloSum:k = gsolo1 + gsolo2 + gsolo3 + gsolo4 + gsolo5 + gsolo6 + gsolo7 + gsolo8 // sum of all solo buttons

  if gsolo1 == 1 then
  status1:k = 1
  elseif SoloSum > 0 then
  status1 = 0
  else
  status1 = (1 - gmute1)
  endif                   // expand macro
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
  // generate a trigger if any of the input variables changes
  trig:k = changed(gstr1, gstr2, gstr3, gstr4, gstr5, gstr6, gstr7, gstr8, status1, status2, status3, status4, status5, status6, status7, status8)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:
  gwave = ftgen(1, 0, 4096, 10, i(gstr1) * i(status1), i(gstr2) * i(status2), i(gstr3) * i(status3), i(gstr4) * i(status4), i(gstr5) * i(status5), i(gstr6) * i(status6), i(gstr7) * i(status7), i(gstr8) * i(status8))
  rireturn
  if trig == 1 then
  chnset "tablenumber(1)", "table1" // update table display
  endif
endin

instr 3
  cps:i = cpsmidinn(p4)   // CPS from midi note played
  amp:i = 0.5 * p5 / 127  // amplitude from midi note velocity
  a1:a = oscili:a(amp, cps, gwave) // audio oscillator read GEN10 wave created
  env:a = linsegr:a(0, 0.01, 1, 0.1, 0) // amplitude envelope to prevent clicks
  a1 = a1 * env           // apply envelope
  outs a1, a1             // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 40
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
