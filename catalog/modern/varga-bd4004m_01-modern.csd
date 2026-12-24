<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-bd4004m_01-modern.csd: Bass Drum with an All-Pass Sweep
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// convert MIDI note number to frequency

// convert frequency to MIDI note number

// convert velocity to amplitude

// convert amplitude to velocity

seed 0

instr 1

  kgoto start01

  vol:i = table:i(0, 64)             // volume
  bpm:i = table:i(1, 64)             // tempo
  rel:i = table:i(2, 64)             // release time (sec.)
  del:i = table:i(3, 64)             // delay time
  mod0:i = table:i(4, 64)            // random mod. of delay (sec.)
  mod1:i = table:i(5, 64)            // rnd. mod. of velocity
  f01:i = table:i(6, 64)             // oscillator start frequency (rel.)
  fd1:i = table:i(7, 64)             // frequency envelope decay speed
  bw01:i = table:i(8, 64)            // OSC1 BP bandwidth (rel.)
  hp1:i = table:i(9, 64)             // OSC1 HP frequency (rel.)
  apf1:i = table:i(10, 64)           // OSC1 allpass filter start freq. (rel.)
  apf2:i = table:i(11, 64)           // OSC1 allpass filter end freq.
  apdx:i = table:i(12, 64)           // OSC1 allpass filter envelope speed
  fr3:i = table:i(13, 64)            // OSC2 HP1 frequency / base frq.
  mx3:i = table:i(14, 64)            // OSC2 HP1 mix
  fr4:i = table:i(15, 64)            // OSC2 output HP frq. / base freq.
  mx2:i = table:i(16, 64)            // OSC2 output gain
  hp2:i = table:i(17, 64)            // output HP (OSC1+OSC2) frq. (rel. to note f.)
  bw02:i = table:i(18, 64)           // output HP resonance
  fr1:i = table:i(19, 64)            // output LP start freq. 1 (rel.)
  fdx1:i = table:i(20, 64)           // output LP freq. 1 envelope decay speed
  fr2:i = table:i(21, 64)            // output LP start freq. 2
  fdx2:i = table:i(22, 64)           // output LP freq. 2 envelope decay speed
  fxBP1:i = table:i(23, 64)          // noise BP start frequency (Hz)
  fxBP2:i = table:i(24, 64)          // noise BP end frequency
  bw1:i = table:i(25, 64)            // noise BP bandwidth/freq.
  fxLP1:i = table:i(26, 64)          // noise LP start frequency (Hz)
  fxLP2:i = table:i(27, 64)          // noise LP end frequency
  fxd:i = table:i(28, 64)            // noise filter envelope speed
  attn1:i = table:i(29, 64)          // noise attack time (sec.)
  decn1:i = table:i(30, 64)          // noise decay speed
  mxn:i = table:i(31, 64)            // noise mix

  i001:i = 1 / 65536
  mkey:i = p4                        // MIDI key number
  mvel:i = p5                        // MIDI velocity
  vel:i = (0.0039 + ((mvel) * (mvel)) / 16192.0) // convert velocity
  im0:i = unirand:i(2)
  im1:i = unirand:i(2)
  vel = vel * (1 + (im1 - 1) * mod1) // randomized velocity
  del = del + ((im0 - 1) * mod0)     // randomized delay
  btime:i = 60 / bpm                 // beat time
  i002:i = exp(log(i001) * (del + rel + 16 / kr) / rel)
  vol = vel * vol

  cps:i = (440.0 * exp(log(2.0) * ((mkey) - 69.0) / 12.0)) // base freq.
  ifmax:i = sr * 0.48                // max. allowed freq.
  hp2 = hp2 * cps
  bw02x:i = hp2 / bw02
  fxLP2 = fxLP2 - fxLP1
  fxBP2 = fxBP2 - fxBP1
  apf2 = apf2 - apf1

  xtime:i = (rel + del + 16 / kr)

  p3 = p3 + xtime                    // increase note length

start01:

  envn1:k = expseg:k(1, btime / decn1, 0.5) // noise generator
  envn2:k = linseg:k(0, attn1, 1, 1, 1)
  envn:a = interp(envn1 * envn2)
  envn3:k = expseg:k(1, btime / fxd, 0.5)
  envn3 = (1 - envn3)
  fxBPf:k = fxBP1 + (envn3 * fxBP2)
  a1l:a = unirand:a(2)
  a1l = butterbp(mxn * 32768 * (a1l - 1) * envn, fxBPf, fxBPf * bw1)
  a1l = butterlp(a1l, fxLP1 + (fxLP2 * envn3))

  amp1:k = expseg:k(1, p3 - xtime, 1, xtime, i002) // envelopes
  frq1:k = expseg:k(1, btime / fd1, 0.5)
  frq:k = cps * (1 + frq1 * (f01 - 1)) // kfrq = osc. frequency
  apfr:k = expseg:k(1, btime / apdx, 0.5) // kapfr = allpass filter frequency
  apfr = frq * (apf1 + apf2 * (1 - apfr))
  frx1:k = expseg:k(1, btime / fdx1, 0.5)
  frx2:k = expseg:k(1, btime / fdx2, 0.5)
  frx:k = frq * (frx1 * fr1 + frx2 * fr2)
  frx = (frx > ifmax ? ifmax : frx)  // kfrx = LP filter frequency

  numh:k = sr / (2 * frq)            // oscillator
  a1:a = buzz(sr / (10 * 3.14159265), frq, numh, 256, 0)
  a2:a = buzz(sr / (10 * 3.14159265), frq, numh, 256, 0.5)
  a1 = tone((a1 - a2) * 16384, 10)
  a2 = a1                            // a1 = a2 = osc. signal

  a1 = butterhp(a1, frq * hp1)       // filters
  a1 = butterbp(a1, frq, frq * bw01)
  a1x:a = tone(a1, apfr)
  a1 = 2 * a1x - a1
  a3:a = butterhp(a2, frq * fr3)
  a2 = a2 + a3 * mx3
  a2 = butterhp(a2, frq * fr4)
  a0x:a = a2 * mx2 + a1
  tmp:a = butterbp(a0x * bw02, hp2, bw02x)
  a0x = butterhp(a0x + tmp, hp2)
  a0x = butterlp(a0x, frx)

  a0y:a = delay((a0x + a1l) * vol * amp1, del)

  outall a0y / 39480

endin
</CsInstruments>
<CsScore>
t 0.00 150.000  // tempo

#define rhytm1(STIME) #

i 1 [$STIME+0.0000] 0.4375 31 120
i 1 [$STIME+1.0200] 0.4375 31 116
i 1 [$STIME+2.0100] 0.4375 31 124
i 1 [$STIME+3.0000] 0.4375 31 116

i 1 [$STIME+4.0000] 0.4375 31 118
i 1 [$STIME+4.9900] 0.4375 31 116
i 1 [$STIME+5.9800] 0.4375 31 114
i 1 [$STIME+6.9700] 0.4375 31 112

#

$rhytm1(0)
$rhytm1(8)

f 64 0 32 -2
    1.5      // volume
    150      // tempo
    0.1667   // release time (sec.)
    0.01     // delay time
    0.0      // random mod. of delay (sec.)
    0.0      // rnd. mod. of velocity
    5.3333   // oscillator start frequency (rel.)
    14.0     // frequency envelope decay speed
    0.5      // OSC1 BP bandwidth (rel.)
    0.0625   // OSC1 HP frequency (rel.)
    2.0      // OSC1 allp. filter start freq. (rel.)
    0.0625   // OSC1 allpass filter end freq.
    8        // OSC1 allpass filter envelope speed
    8        // OSC2 HP1 frequency (rel.)
    -3       // OSC2 HP1 mix
    0.5      // OSC2 output HP frq. (rel.)
    0.4      // OSC2 output gain
    1.0      // output HP frq. (rel. to note f.)
    2.0      // output HP resonance
    24       // output LP start freq. 1 (rel.)
    16       // output LP freq. env. 1 decay speed
    8        // output LP start freq. 2
    8        // output LP freq. env. 2 decay speed
    7040     // noise BP start frequency (Hz)
    7040     // noise BP end frequency
    2        // noise BP bandwidth/freq.
    3520     // noise LP start frequency (Hz)
    55       // noise LP end frequency
    12       // noise filter envelope speed
    0.01     // noise attack time (sec.)
    3        // noise decay speed
    0.15     // noise mix

f 256 0 262144 10 1

e  // end of score
</CsScore>
</CsoundSynthesizer>
