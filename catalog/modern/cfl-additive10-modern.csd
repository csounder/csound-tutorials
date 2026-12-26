<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-additive10-modern.csd: Additive 10
// Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Additive 10
// ;  based on the QuteCsound Example:
// ;  "Harmonic Additive Synthesis 1"
// ;  by Iain McCurdy
// ; Expanded for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.01        // Envelope: Attack, 0.001 to 6
gdec@global:k init 1           // Envelope: Decay, 0 to 1
gsus@global:k init 1           // Envelope: Sustain, 0 to 1
grel@global:k init 0.5         // Envelope: Release, 0.001 to 6
glfotype@global:k init 1       // LFO: Shape, 0 to 5
gspread@global:k init 0.5      // Spread, 0 to 1
gdetune@global:k init 0        // Detune, -0.5 to 0.5
glfoamp@global:k init 0        // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7     // LFO: Rate, 0 to 20
gkq@global:k init 0            // Resonance, 0 to 1
gPartAmp1@global:k init 1      // Partials: 1, 0 to 1
gPartAmp2@global:k init 0.5    // Partials: 2, 0 to 1
gPartAmp3@global:k init 0.33333 // Partials: 3, 0 to 1
gPartAmp4@global:k init 0.25   // Partials: 4, 0 to 1
gPartAmp5@global:k init 0.2    // Partials: 5, 0 to 1
gPartAmp6@global:k init 0.166667 // Partials: 6, 0 to 1
gPartAmp7@global:k init 0.14   // Partials: 7, 0 to 1
gPartAmp8@global:k init 0.125  // Partials: 8, 0 to 1
gPartAmp9@global:k init 0.11   // Partials: 9, 0 to 1
gPartAmp10@global:k init 0     // Partials: 10, 0 to 1
gwarp@global:k init 1          // Warp partial spacing, 0 to 2
gcenttmp@global:k init 0       // Cents, -100 to 100
gsemi@global:k init 0          // Semitones, -12 to 12
gcut@global:k init 0           // Kcut
gharm@global:k init 0          // Kharm
gvoices@global:k init 12       // Number of voices, 1 to 16
gdelfo@global:k init 0.5       // LFO: Onset delay, 0 to 30
gfco@global:k init 20000       // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1       // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1       // Filter: Decay, 0 to 1
gfiltsus@global:k init 1       // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5     // Filter: Release, 0.001 to 6
gfiltadsrbypass@global:k init 0 // Filter: ADSR bypass, 0 to 1

// Original GUI defaults; native host reapplies current values before prime.

seed 0

gsine@global:i = ftgen(0, 0, 4096, 10, 1) // Sine Wave
turnon 22
instr 1999                     // the end
  event_i "e", 0, 10
endin

instr 2
  rnd1:i = gauss:i(1)
  rnd2:i = gauss:i(1)
  rnd3:i = gauss:i(1)
  rnd4:i = gauss:i(1)
  rnd5:i = gauss:i(1)
  rnd6:i = gauss:i(1)
  rnd7:i = gauss:i(1)
  rnd8:i = gauss:i(1)
  rnd9:i = gauss:i(1)
  rnd10:i = gauss:i(1)

  krnd:k init 0                // Partial spacing random factor, 0 to 1

  grnd1@global:k = 1 + (rnd1 * krnd)
  grnd2@global:k = 1 + (rnd2 * krnd)
  grnd3@global:k = 1 + (rnd3 * krnd)
  grnd4@global:k = 1 + (rnd4 * krnd)
  grnd5@global:k = 1 + (rnd5 * krnd)
  grnd6@global:k = 1 + (rnd6 * krnd)
  grnd7@global:k = 1 + (rnd7 * krnd)
  grnd8@global:k = 1 + (rnd8 * krnd)
  grnd9@global:k = 1 + (rnd9 * krnd)
  grnd10@global:k = 1 + (rnd10 * krnd)
endin

instr 1
  cut:k = tonek(gcut, 10)
  harm:k = tonek(gharm, 10)
  spread:k = tonek(gspread, 10)
  detune:k = tonek(gdetune, 10)
  kq:k = tonek(gkq, 10)

  // ;Tuning Block:
  gbend@global:k init 0        // pitch bend
  centtmp:k = gcenttmp
  semi:k = gsemi
  midinn:i = p4
  kcent:k = centtmp * 0.01
  frq1:k = cpsmidinn(midinn + semi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + semi + kcent + detune + gbend)
  amp:i = 1 * p5 / 127

  gainscale:i = 0.5

  PartAmp1:k = gPartAmp1
  PartAmp2:k = gPartAmp2
  PartAmp3:k = gPartAmp3
  PartAmp4:k = gPartAmp4
  PartAmp5:k = gPartAmp5
  PartAmp6:k = gPartAmp6
  PartAmp7:k = gPartAmp7
  PartAmp8:k = gPartAmp8
  PartAmp9:k = gPartAmp9
  PartAmp10:k = gPartAmp10
  warp:k = gwarp               // 0-2

  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  part1:a = oscili:a(amp * PartAmp1 * env, (frq1 * grnd1) + klfo, gsine)
  part2:a = oscili:a(amp * PartAmp2 * env, ((frq1 + (frq1 * warp)) * grnd2) + klfo, gsine)
  part3:a = oscili:a(amp * PartAmp3 * env, ((frq1 + (frq1 * 2 * warp)) * grnd3) + klfo, gsine)
  part4:a = oscili:a(amp * PartAmp4 * env, ((frq1 + (frq1 * 3 * warp)) * grnd4) + klfo, gsine)
  part5:a = oscili:a(amp * PartAmp5 * env, ((frq1 + (frq1 * 4 * warp)) * grnd5) + klfo, gsine)
  part6:a = oscili:a(amp * PartAmp6 * env, ((frq2 + (frq2 * 5 * warp)) * grnd6) + klfo, gsine)
  part7:a = oscili:a(amp * PartAmp7 * env, ((frq2 + (frq2 * 6 * warp)) * grnd7) + klfo, gsine)
  part8:a = oscili:a(amp * PartAmp8 * env, ((frq2 + (frq2 * 7 * warp)) * grnd8) + klfo, gsine)
  part9:a = oscili:a(amp * PartAmp9 * env, ((frq2 + (frq2 * 8 * warp)) * grnd9) + klfo, gsine)
  part10:a = oscili:a(amp * PartAmp10 * env, ((frq2 + (frq2 * 9 * warp)) * grnd10) + klfo, gsine)

  out1:a = part1 + part2 + part3 + part4 + part5
  out2:a = part6 + part7 + part8 + part9 + part10

  if gfiltadsrbypass == 0 then
  outA:a = moogladder(out1, gfco, gkq * 0.99)
  outB:a = moogladder(out2, gfco, gkq * 0.99)
  out1 = balance(outA, out1)
  out2 = balance(outB, out2)
  else
  filt:k = madsr:k(i(gfiltatt), i(gfiltdec), i(gfiltsus), i(gfiltrel))
  out1 = moogladder(out1, filt * gfco, gkq * 0.99)
  out2 = moogladder(out2, filt * gfco, gkq * 0.99)
  out1 = clip(out1, 0, 0.99)
  out2 = clip(out2, 0, 0.99)
  endif

  // ;Spread Section:
  outL:a = ((out1 * spread) + (out2 * (1 - spread))) * 0.5
  outR:a = ((out1 * (1 - spread)) + (out2 * spread)) * 0.5

  outs (outL * gainscale) * 2.4, (outR * gainscale) * 2.4
endin

// ; Voice "Stealing" Instrument
instr 22
  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin

// Init-only native Off/overflow reset; leave the randomization controller intact.
</CsInstruments>
<CsScore>
i 1999 0 10  // stops after 10 seconds
i 2    0 7.5
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
