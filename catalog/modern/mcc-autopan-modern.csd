<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-autopan-modern.csd: Autopan and Tremolo
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

ghanning@global:i = ftgen(0, 0, 8192, 20, 2, 1)

opcode PanTrem, aa, aakkkKkK
  inL:a, inR:a, rate:k, depth:k, kmode:k, kwave:k, bias:k, duty:k xin // read in input arguments
  trig:k = changed(kwave)        // if LFO waveform type is changed generate a momentary '1' (bang)
  if trig=1 then                 // if a 'bang' has been generated in the above line
  reinit UPDATE                  // begin a reinitialization pass from label 'update' so that LFO waveform type can be updated
  endif                          // end of this conditional branch
UPDATE:                          // label called update
  iwave:i = i(kwave)
  iwave = limit:i(iwave, 0, 6)
  if iwave == 3 then             // if 'randomi' is chosen...
  klfo:k = randomi:k(-depth, depth, rate, 1)
  elseif iwave == 4 then         // or if 'randomh' is chosen...
  klfo = randomh:k(-depth, depth, rate, 1)
  elseif iwave == 5 then         // or if 'rspline' is chosen...
  klfo = rspline:k(-depth, depth, rate, rate * 2)
  elseif iwave == 6 then         // or if 'user' has been chosen...
  aphs:a = phasor:a(rate)        // create a linear pointer from 0 to 1
  aphs = pdhalf(aphs, bias)      // distort the linearity using pdhalf
  kphs:k = downsamp(aphs)        // downsample to krate
  klfo = tablei:k(kphs, ghanning, 1) // read
  klfo = pow:k(klfo, duty)
  klfo = ((klfo * 2) - 1) * depth
  else                           // otherwise (use lfo opcode)
  klfo = lfo:k(depth, rate, iwave) // create an LFO
  endif
  rireturn                       // return from reinitialization pass
  klfo = (klfo * 0.5) + 0.5      // rescale and offset LFO so it stays within the range 0 - 1 about the value 0.5
  if iwave=2 || iwave == 4 then  // if square wave modulation has been chosen...
  klfo = portk(klfo, 0.001)      // smooth the square wave a tiny bit to prevent clicks
  endif                          // end of this conditional branch
  if kmode=0 then                // pan ;if panning mode is chosen from button bank...
  alfo:a = interp(klfo)          // interpolate k-rate LFO and create a-rate variable
  outL:a = inL * sqrt(alfo)      // redefine global audio left channel signal with auto-panning
  outR:a = inR * (1 - sqrt(alfo)) // redefine global audio right channel signal with auto-panning
  indicator:k = (klfo > 0.5 ? 1 : 0)
  chnset indicator, "indicator"
  elseif kmode=1 then            // trem ;if tremolo mode is chosen from button bank...
  indicator = (klfo > 0.5 ? 1 : 0)
  if changed:k(indicator) == 1 then
  chnset indicator, "indicator"
  endif
  klfo = klfo + (0.5 - (depth * 0.5)) // modify LFO at zero depth value is 1 and at max depth centre of modulation is 0.5
  alfo = interp(klfo)            // interpolate k-rate LFO and create a-rate variable
  outL = inL * (alfo^2)          // redefine global audio left channel signal with tremelo
  outR = inR * (alfo^2)          // redefine global audio right channel signal with tremelo
  endif                          // end of this conditional branch
  xout outL, outR                // send audio back to caller instrument
endop

instr 1
  rate:k init 0.5                // Frequency Hz, 0.1 to 50
  ktempo:k init 30               // Tempo BPM, 6 to 3000
  depth:k init 1                 // Depth, 0 to 1
  kmode:k init 1                 // Mode, 1 to 2: Autopan | Tremolo
  wave:k init 1                  // Wave, 1 to 7: Sine | Triangle | Square | Randomi | Randomh | Rspline | User
  bias:k init 0                  // Bias, -1 to 1
  duty:k init 1                  // Duty, 0.01 to 2000
  level:k init 1                 // Level, 0 to 1
  test:k init 0                  // Test tone

  trig:k = changed(rate)
  trig2:k = changed(ktempo)
  if trig=1 then
  chnset rate * 60, "tempo"
  elseif trig2=1 then
  chnset ktempo / 60, "rate"
  endif

  if test=1 then
  a1:a = vco2(0.2, 300, 4, 0.5)
  a2:a = a1
  else
  a1 = diskin2:a("fox.wav", 1, 0, 1) // the live input
  a2 = a1
  endif

  a1, a2 PanTrem a1, a2, rate, depth, kmode - 1, wave - 1, bias, duty
  a1 = a1 * level
  a2 = a2 * level
  outs a1 * 0.85, a2 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
