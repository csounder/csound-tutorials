<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-taupe-modern.csd: Taupe
// Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 10, 8, 0, 6, 0, 4, 0, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1)

// ;  Taupe
// ; by Richard Boulanger
// ;  from "Trapped in Convert - 1979"
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com

gatt@global:k init 0.06                               // Attack, 0.001 to 6
gdec@global:k init 0.8                                // Decay, 0 to 1
gsus@global:k init 0.8                                // Sustain, 0 to 1
grel@global:k init 1                                  // Release, 0.001 to 6
gcenttmp@global:k init 0                              // Cents, -100 to 100
gsemi@global:k init 0                                 // Semitones, -12 to 12
gdetune@global:k init 0                               // Detune, -0.5 to 0.5
gvoices@global:k init 12                              // Number of voices, 1 to 24
gspread@global:k init 1                               // Spread, 0 to 1
grand@global:k init 200                               // Random frequency, 20 to 400
grandamp@global:k init 20                             // Random amplitude, 1 to 72
seed 0

turnon 22

// taupe
instr 1999                                            // the end
  event_i "e", 0, 9
endin

instr 1
  // ;Tuning Block:
  gbend@global:k init 0                               // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127

  // krand tonek gkrand, 20
  // ifreq   =      cpspch(p5)                    ; p5 = freq

  // p6 = amp
  k2:k = randh:k(grandamp, grand, 0.1)                // p7 = reverb send factor
  k3:k = randh:k(grandamp * 0.98, grand * 0.91, 0.2)  // p8 = rand amp
  k4:k = randh:k(grandamp * 1.2, grand * 0.96, 0.3)   // p9 = rand freq
  k5:k = randh:k(grandamp * 0.9, grand * 1.3)

  // kenv    linenr  iamp, i(gkatt), i(gkrel), 0.001
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))

  a1:a = oscil:a(env, frq1 + k2, 1, 0.2)
  a2:a = oscil:a(env * 0.91, (frq1 + 0.004) + k3, 2)  // , .3
  a3:a = oscil:a(env * 0.85, (frq2 + 0.006) + k4, 3)  // , .5
  a4:a = oscil:a(env * 0.95, (frq2 + 0.009) + k5, 4)  // , .8

  out1:a = a1 + a2
  out2:a = a3 + a4
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5
  outs (outL * amp) * 0.71, (outR * amp) * 0.71

endin

// ; Voice "Stealing" Instrument
instr 22
  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 9  // stops after 9 seconds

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
