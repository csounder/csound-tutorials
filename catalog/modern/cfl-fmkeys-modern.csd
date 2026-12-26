<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-fmkeys-modern.csd: FM Keys
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 1, "fwavblnk.aiff", 0, 0, 0)

// ;  FM Keys
// ; by Colman O'Reilly
// ; www.colmanoreilly.com
gcenttmp@global:k init 0    // Cents, -100 to 100
gsemi@global:k init 0       // Semitones, -12 to 12
gatt@global:k init 0.01     // Envelope: Attack, 0.001 to 6
gdec@global:k init 0.8      // Envelope: Decay, 0 to 1
gsus@global:k init 0.8      // Envelope: Sustain, 0 to 1
grel@global:k init 0.08     // Envelope: Release, 0.001 to 6
gspread@global:k init 0.5   // Spread, 0 to 1
gdetune@global:k init 0     // Detune, -0.5 to 0.5
glfoamp@global:k init 0     // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7  // LFO: Rate, 0 to 20
gkq@global:k init 0         // Resonance, 0 to 1
glfotype@global:k init 1    // LFO: Shape, 0 to 5
gvoices@global:k init 12    // Number of voices, 1 to 24
ginstr@global:k init 0      // Instrument select, 0 to 2
gkc1@global:k init 6.77     // Modulation index, 0.001 to 10
gvdepth@global:k init 0.005 // Vibrato: Depth, 0.001 to 5
gvrate@global:k init 6      // Vibrato: Rate, 0.001 to 10
gdelfo@global:k init 0.5    // LFO: Onset delay, 0 to 30
gfco@global:k init 20000    // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1    // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1    // Filter: Decay, 0 to 1
gfiltsus@global:k init 1    // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5  // Filter: Release, 0 to 1
gfqstart@global:k init 0    // Start frequency
gfiltadsrbypass@global:k init 0 // Filter: End, 0 to 1

turnon 3
instr 1999                  // the end
  event_i "e", 0, 9
endin

instr 2
  gbend@global:k init 0     // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  frqb31:k = cpsmidinn(midinn + gsemi + kcent + gbend - 19)
  frqb32:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend - 19)
  amp:i = 0.2 * p5 / 127

  igain:i = 2.5
  kc1:k = tonek(gkc1, 10)
  vdepth:k = tonek(gvdepth, 10)
  vrate:k = tonek(gvrate, 10)
  delfo:k = tonek(gdelfo, 10)
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  delfo = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  if ginstr == 0 then
  out1:a = fmb3(amp * env, frqb31 + klfo, kc1, 5, vdepth, vrate, 1, 1, 1, 1, 1)
  out2:a = fmb3(amp * env, frqb32 + klfo, kc1, 5, vdepth, vrate, 1, 1, 1, 1, 1)
  elseif ginstr == 1 then
  out1 = fmrhode(amp * env, frq1 + klfo, kc1, 0, gvdepth, gvrate, 1, 1, 1, 2, 1)
  out2 = fmrhode(amp * env, frq2 + klfo, kc1, 0, gvdepth, gvrate, 1, 1, 1, 2, 1)
  elseif ginstr == 2 then
  out1 = fmwurlie(amp * env, frq1 + klfo, kc1, 1, vdepth, vrate, 1, 1, 1, 2, 1)
  out2 = fmwurlie(amp * env, frq2 + klfo, kc1, 1, vdepth, vrate, 1, 1, 1, 2, 1)
  endif

  if gfiltadsrbypass == 0 then
  outA:a = moogladder(out1, gfco, gkq * 0.99)
  outB:a = moogladder(out2, gfco, gkq * 0.99)
  out1 = balance(outA, out1)
  out2 = balance(outB, out2)
  else
  filt:k = madsr:k(i(gfiltatt), i(gfiltdec), i(gfiltsus), i(gfiltrel))
  out1 = moogladder(out1, filt * gfco, gkq)
  out2 = moogladder(out2, filt * gfco, gkq)
  out1 = clip(out1, 0, 1)
  out2 = clip(out2, 0, 1)
  moregain:i = 3
  out1 = out1 * moregain
  out2 = out2 * moregain
  endif

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5
  outs outL * igain, outR * igain
endin

// ; Voice "Stealing" Instrument
instr 3
  kinstr:k init 2
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 9  // stops after 9 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
