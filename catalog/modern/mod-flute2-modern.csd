<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-flute2-modern.csd: A Flute That Can Slur
// Lee Zakian. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 2, 0.5, 0.03, 0.004, 0.002, 0.001, 0.001)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)

// flute
// Lee Zakian
// 9/12/02 1:28:06 PM

zakinit 30, 30

instr 2                              // flute
  dur:i = abs(p3)                    // Absolute value of Duration
  pch1:i = cpspch(p6)
  pch2:i = cpspch(p5)
  pch:k = pch2
  iport:i = 0.03                     // Portamento 0-1 for slurred notes: 0.01 = clean slur, 0.9 = slow gliss
  att:i = 0.03                       // Attack (short) for single notes or 1st note of slur
  dec:i = p10                        // Decay 0-1 for diminuendo: 0.05 = slight decay, 0.9 = long decay
  vibd:i = p11                       // Vibrato Depth 0-1
  vibs:i = p12                       // Vibrato Speed 2-8 Hz
  iout:i = p13                       // To Processing or Mixer
  rise:i = dur * p9                  // Peak Swell 0-1: 0.01 = sharp accent, 0.9 = crescendo
  dovib:i = 1                        // Vibrato except on short notes
  cut:i = (p5 > 9.11 ? 3500 : 2000)  // Cut high partials
  iamp:i = p4                        // Tied note starts at amp ramp
  i1:i = -1                          // Tied note phase
  i2:i = -1                          // Vibrato phase
  dclk:k = linseg:k(0, 0.001, 2, p3 - 0.5, 2, 0.01, 1, 0.001, 0) // declick envelope
  ir:i = tival()                     // Tied note conditional Init block
  tigoto tie
  i1 = 0                             // Reset phase for 1st note
  i2 = 0.25                          // Vibrato phase offset
  iamp = 0                           // Set start amp
  att = 0.07                         // Longer Attack for 1st note of slur
  // tie
tie:
  adjust:i = att + dec
  if dur >= adjust igoto doamp       // Adjust ramp duration on short notes, 10ms limit
  att = (dur / 2) - 0.005
  dec = att                          // Timespan can not be 0
  adjust = dur - 0.01                // Ensure ilen != 0 for linseg)
  dovib = 0                          // No vibrato on short notes
  iport = 0.007                      // Smooth Portamento on tied notes
  // AMPLITUDE RAMP (chiff, low pass filters)
doamp:
  len:i = dur - adjust               // Create amplitude amp
  amp:a = linseg:a(iamp, att, p4, len, p4, dec, p7)
  if ir == 1 goto pitch              // No chiff on tied notes
  ichiff:i = p4 / 25                 // Chiff set to % of volume
  fac1:i = (p5 > 9.01 ? 3.0 : 1.)    // Balance chiff with register
  fac2:i = (p5 > 9.01 ? 0.1 : 0.2)
  ramp:a = linseg:a(0, 0.005, ichiff, 0.02, ichiff * 0.5, 0.05, 0, 0, 0)
  anoise:a = randi:a(ramp, amp)
  chiff1:a = reson(anoise, 2000, 400, 1, 1) // Fixed hifreq filters, wide bandwidths
  chiff2:a = reson(anoise, 4000, 800, 1, 1)
  chiff3:a = reson(anoise, pch2 * 2, 40, 0, 1) // Pitched chiff filter, narrow bandwidth
  achiff:a = (chiff1 + chiff2) * fac1 + (chiff3 * fac2)
  // pitch
pitch:
  if ir == 0 || p6 == p5 kgoto expr  // Skip pitchramp on 1st note or tie
  pramp:k = linseg:k(pch1, iport, pch2, dur - iport, pch2)
  pch = pramp
  // EXPRESSION (rise, fall, vibrato)
expr:
  rise = (p9 > 0. ? rise : att)      // Maximum accent shape
  fall:i = dur - rise
  p8 = ((p8 + p4) > 0. ? p8 : -p4)   // p4-p8 > or = 0
  slur:a = linseg:a(0, rise, p8, fall, 0) // Make vibrato
  if dovib == 0 goto play            // No vibrato on short notes
  vib:a = oscili:a(p11, p12, 2, 0.25) // Vibrato (f2) with phase offset
  vib = vib + 0.5
  slur = slur * vib
  // play
play:
  aamp:a = amp + slur
  flute:a = oscil3:a(aamp, pch, 1, i1)
  sig:a = butterlp(flute, cut, 1)    // Trim high note partials
  zawm sig + (achiff * 0.15) * dclk, iout
endin

instr 93                             // Reverb
  iin:i = p4
  iout:i = p5                        // to mixer or write to disk
  rvbtime:i = p6                     // reverb in seconds
  wet:i = p7                         // amount of signal processed with reverb
  dry:i = 1 - p7                     // amount of signal not processed with reverb
  hfroll:i = p8                      // low pass filter: high frequency rolloff
  hfdiff:i = p9                      // high frequency diffusion
  dclk:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0) // declick envelope
  sig:a = zar(iin)
  outrev:a = nreverb(sig * wet, p6, p9)
  aout:a = tone(outrev, p8)
  zawm (aout + (sig * dry)) * dclk, iout // to MIXER
endin

instr 98                             // 2 in 2 out MIXER

  // ++channel 1
  a1:a = zar(p4)                     // IN
  gL1:i = p5 * p6                    // gain
  gR1:i = p5 * (1 - p6)              // pan
  // ++channel 2
  a2:a = zar(p7)                     // IN
  gL2:i = p8 * p9                    // gain
  gR2:i = p8 * (1 - p9)              // pan
  outL:a = (gL1 * a1) + (gL2 * a2)
  outR:a = (gR1 * a1) + (gR2 * a2)
  outs outL, outR
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// FLUTE
// Lee Zakian
// 9/12/02 1:28:06 PM

// Flute table
// GEN 10, fundamenal/partials

// Vibrato

// Tempo
t 0 45 8 30

// P1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13
// Instr    Sta Dur Amp Pitch Pitch Amp Amp Peak Dim Vibrato Vibrato OUT
//      From To                                    Depth Speed
i 2 0 -0.48 .305 9.06  9.06 np4 .427 .3  .1 .5  4   1
i 2 + -0.48 .244 9.03  pp5  np4 .336 .5  .  .   4   .
i 2 + 1.44  .366 9.10  9.10 0   .488 .03 .3 .65 5.5 .
i 2 + -0.48 .336 9.06  pp5  np4 .458 .3  .  .   4   .
i 2 + -0.48 .305 9.03  pp5  np4 .397 .   .  .   4   .
i 2 + 0.48  .305 9.06  9.06 0   .397 .   .  .   4   .
i 2 + -0.96 .244 10.02 pp5  np4 .488 .1  .  .   5.5 .
i 2 + -1.92 .336 10.01 pp5  0   .458 .7  .5 .3  3   .

// REVERB
// instr sta dur IN OUT rvbtime wet rolloff diff
//p1 p2 p3 p4 p5 p6  p7 p8   p9
i 93 0  8  1  2  2.5 .3 2500 .3

// MIXER |CH 1 |CH 2
// In/Gain/Pan         i g p i g p
// p1 p2 p3 p4   p5   p6 p7   p8   p9
// instr sta  dur
i 98 0 8 2 .5 .5 2 .5 .5
</CsScore>
</CsoundSynthesizer>
