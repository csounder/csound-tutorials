<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-flanger-tzero-modern.csd: Flanger with Two Shapes
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

opcode Flanger(ain:a, rate:k, depth:k, kdelay:k, fback:k, lfoshape:k):a
  // read in input arguments
  parabola:i = ftgentmp(0, 0, 131072, 19, 0.5, 1, 180, 1) // u-shape parabola for lfo
  sine:i = ftgentmp(0, 0, 131072, 19, 1, 0.5, 0, 0.5)  // sine-shape for lfo
  triangle:i = ftgentmp(0, 0, 131072, 7, 0, 131072 / 2, 1, 131072 / 2, 0) // triangle-shape for lfo
  dlt:a = interp(kdelay)                               // a new a-rate variable 'adlt' is created by interpolating the k-rate variable 'kdlt'
  if lfoshape == 1 then
  mod:a = oscili:a(depth, rate, parabola)              // oscillator that makes use of the positive domain only u-shape parabola
  elseif lfoshape == 2 then
  mod = oscili:a(depth, rate, sine)                    // oscillator that makes use of the positive domain only sine wave
  elseif lfoshape == 3 then
  mod = oscili:a(depth, rate, triangle)                // oscillator that makes use of the positive domain only triangle
  elseif lfoshape == 4 then
  mod = randomi:a(0, depth, rate, 1)
  else
  mod = randomh:a(0, depth, rate, 1)
  endif
  dlt = sum:a(dlt, mod)                                // static delay time and modulating delay time are summed
  delsig:a = flanger(ain, dlt, fback, 1.2)             // flanger signal created
  delsig = dcblock(delsig)
  aout:a = sum:a(ain * 0.5, delsig * 0.5)              // create dry/wet mix
  xout aout                                            // send audio back to caller instrument
endop

instr 1
  rate:k init 0.15                                     // Rate, 0.001 to 40
  depth:k init 0.005                                   // Depth, 0 to 0.01
  kdelay:k = 0.0001                                    // Delay, 0.0001 to 0.1
  fback:k init 0                                       // Feedback, -1 to 1
  level:k init 1                                       // Level, 0 to 1
  lfoshape:k init 1                                    // LFO shape, 1 to 5: parabola | sine | triangle | randomi | randomh
  ThruZero:k init 1                                    // Thru zero
  mix:k init 0.5                                       // Mix, 0 to 1

  // a1,a2 ins     ;read live stereo audio input
  a1:a = pinkish(0.2)                                  // for testing...
  a2:a = pinkish(0.2)

  porttime:k = linseg:k(0, 0.001, 0.1)
  kdelay = portk(kdelay, porttime)

  fla1:a = Flanger(a1, rate, depth, kdelay, fback, lfoshape) // call udo (left channel)
  fla2:a = Flanger(a2, rate, depth, kdelay, fback, lfoshape) // call udo (right channel)

  if ThruZero == 1 then                                // if 'Thru.Zero' mode is selected...
  a1 = delay(a1, 0.0001)
  a2 = delay(a2, 0.0001)
  a1 = ntrpol:a(-a1, fla1, mix)                        // invert delayed dry signal and mix with flanger signal
  a2 = ntrpol:a(-a2, fla2, mix)
  else                                                 // otherwise... (standard flanger)
  a1 = ntrpol:a(a1, fla1, mix)                         // create mix between dry signal and flanger signal
  a2 = ntrpol:a(a2, fla2, mix)
  endif
  outs (a1 * level) * 11, (a2 * level) * 11            // send audio to outputs, scale amplitude according to GUI knob value
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
