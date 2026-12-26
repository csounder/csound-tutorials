<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-granite-modern.csd: Granite
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Granite
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.001                      // Envelope: Attack, 0.001 to 6
gdec@global:k init 1                          // Envelope: Decay, 0 to 1
gsus@global:k init 1                          // Envelope: Sustain, 0 to 1
grel@global:k init 0.4                        // Envelope: Release, 0 to 6
gfqstart@global:k init 0                      // Start frequency
gfqtime@global:k init 0                       // Frequency: Time
gfqend@global:k init 0                        // End frequency
gkq@global:k init 0                           // Resonance, 0 to 1
gspread@global:k init 0.5                     // Spread, 0 to 1
gdetune@global:k init 0                       // Detune, -0.5 to 0.5
glfoamp@global:k init 0                       // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7                    // LFO: Rate, 0 to 20
glfotype@global:k init 1                      // LFO: Shape, 0 to 5
gcenttmp@global:k init 0                      // Cents, -100 to 100
gsemi@global:k init 0                         // Semitones, -12 to 12
gvoices@global:k init 8                       // Number of voices, 1 to 16
ggrrate@global:k init 100                     // Grain: Rate, 1 to 200
gfrpow@global:k init 0                        // Frequency: Distribution, -1 to 1
gwave@global:k init 2                         // Wave shape, 0 to 4
gwin@global:k init 3                          // Envelope shape, 1 to 9
ggdur@global:k init 0.07                      // Grain: Size, 0.001 to 0.1
grandfrq@global:k init 0.01                   // Frequency: Variation, 0.001 to 2
gdelfo@global:k init 0.5                      // LFO: Onset delay, 0 to 30
gfco@global:k init 20000                      // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1                      // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1                      // Filter: Sustain, 0 to 1
gfiltsus@global:k init 1                      // Filter: Decay, 0 to 1
gfiltrel@global:k init 0.5                    // Filter: Release, 0.001 to 6
gfiltadsrbypass@global:k init 0               // Filter: ADSR bypass, 0 to 1

gWin1@global:i = ftgen(1, 0, 4096, 20, 1, 1)  // Hamming
gWin2@global:i = ftgen(2, 0, 4096, 20, 2, 1)  // von Hann
gWin3@global:i = ftgen(3, 0, 4096, 20, 3, 1)  // Triangle (Bartlett)
gWin4@global:i = ftgen(4, 0, 4096, 20, 4, 1)  // Blackman (3-term)
gWin5@global:i = ftgen(5, 0, 4096, 20, 5, 1)  // Blackman-Harris (4-term)
gWin6@global:i = ftgen(6, 0, 4096, 20, 6, 1)  // Gauss
gWin7@global:i = ftgen(7, 0, 4096, 20, 7, 1, 6) // Kaiser
gWin8@global:i = ftgen(8, 0, 4096, 20, 8, 1)  // Rectangle
gWin9@global:i = ftgen(9, 0, 4096, 20, 9, 1)  // Sync
gWave1@global:i = ftgen(10, 0, 16384, 10, 1)  // Sine
gWave2@global:i = ftgen(11, 0, 16384, 7, 1, 16384, -1) // Sawtooth
gWave3@global:i = ftgen(12, 0, 16384, 9, 1, 3, 0, 3, 1, 0, 9, 0, 0.3333, 180) // square-ish
gWave4@global:i = ftgen(13, 0, 4096, 20, 3, 1) // Triangle (Bartlett)
gWave5@global:i = ftgen(14, 0, 4096, 20, 6, 1) // Gauss

turnon 2

// ; Voice "Stealing" Instrument
instr 1999                                    // the end
  event_i "e", 0, 9
endin

instr 2
  kinstr:k init 3
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin

instr 3
  // ;Tuning Block:
  gbend@global:k init 0                       // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127
  delfo:k = tonek(gdelfo, 10)
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  delfo = madsr:k(i(gdelfo), 0.001, 1, 1)     // lfo onset delay
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  kphs:k = 0.5
  fmd:k = tonek(grandfrq, 20)
  fmd1:k = fmd * frq1
  fmd2:k = fmd * frq2
  gdur:k = tonek(ggdur, 20)
  dens:k = tonek(ggrrate, 20)
  maxovr:i = 100
  frpow:k = tonek(gfrpow, 20)
  prpow:k = 0
  pmd:k = 0.5
  wave:k = gwave + 10

  change:k = changed(gwin)
  if change == 1 then
  reinit START
  endif
START:
  out1:a = grain3((frq1 + klfo), kphs, fmd1, pmd, gdur, dens, maxovr, wave, i(gwin), frpow, prpow, 0, 64)
  out2:a = grain3((frq2 + klfo), kphs, fmd2, pmd, gdur, dens, maxovr, wave, i(gwin), frpow, prpow, 0, 64)
  rireturn

  if gfiltadsrbypass == 0 then
  outA:a = moogladder(out1, gfco, gkq * 0.99)
  outB:a = moogladder(out2, gfco, gkq * 0.99)
  out1 = balance(outA, out1)
  out2 = balance(outB, out2)
  else
  filt:k = madsr:k(i(gfiltatt), i(gfiltdec), i(gfiltsus), i(gfiltrel))
  out1 = moogladder(out1, filt * gfco, gkq * 0.99)
  out2 = moogladder(out2, filt * gfco, gkq * 0.99)
  out1 = clip(out1, 0, 1)
  out2 = clip(out2, 0, 1)
  moregain:i = 3
  out1 = out1 * moregain
  out2 = out2 * moregain
  endif

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  gainfix:i = 0.2
  outs (outL * env * gainfix) * 2.6, (outR * env * gainfix) * 2.6
endin
</CsInstruments>
<CsScore>
i 1999 0 9  // stops after 9 seconds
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
