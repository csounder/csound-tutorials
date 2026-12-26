<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-wavelet-grains-modern.csd: Grains from Whole Waves
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// fltk interface code
// label      | width | height | x | y

// switches                                  on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1          // On/Off

// number display boxes  width | height | x  | y

// sliders        min | max | exp | type |   disp      | width | height | x   | y
gOutGain@global:k init 0.2      // Output gain, 0 to 0.2
gFundMin@global:k init 0.5      // , 0.1 to 5000
gFundMax@global:k init 60       // Fundamental random range, 0.1 to 5000
gFundRateMin@global:k init 0.07 // , 0.01 to 2
gFundRateMax@global:k init 0.2  // Fundamental random rate, 0.01 to 2
gFundDeReg@global:k init 0.001  // Fundamental de-regulate, 0.001 to 0.101
gFormMin@global:k init 5        // , 4 to 14
gFormMax@global:k init 12       // Form random range, 4 to 14
gFormRateMin@global:k init 0.07 // , 0.01 to 2
gFormRateMax@global:k init 0.2  // Form random rate, 0.01 to 2
gFormDeReg@global:k init 0.001  // Form de-regulate, 0 to 5
gRvbSnd@global:k init 0.4       // Reverb send, 0 to 1
gRvbTim@global:k init 0.85      // Reverb time, 0 to 1
gAmpModDep@global:k init 0.2    // Amplitude modulation depth, 0 to 1
gPanModDep@global:k init 0.4    // Pan modulation depth, 0 to 0.5
gamp1@global:k init 0           // 1, 0 to 1
gamp2@global:k init 1           // 2, 0 to 1
gamp3@global:k init 1           // 3, 0 to 1
gamp4@global:k init 1           // 4, 0 to 1
gamp5@global:k init 1           // 5, 0 to 1
gamp6@global:k init 1           // 6, 0 to 1
gamp7@global:k init 1           // 7, 0 to 1
gamp8@global:k init 1           // 8, 0 to 1
gamp9@global:k init 1           // 9, 0 to 1
gamp10@global:k init 1          // 10, 0 to 1
gamp11@global:k init 1          // 11, 0 to 1
gamp12@global:k init 1          // 12, 0 to 1
gamp13@global:k init 1          // 13, 0 to 1
gamp14@global:k init 1          // 14, 0 to 1
gamp15@global:k init 1          // 15, 0 to 1
gamp16@global:k init 1          // 16, 0 to 1
gamp17@global:k init 1          // 17, 0 to 1
gamp18@global:k init 1          // 18, 0 to 1
gamp19@global:k init 1          // 19, 0 to 1
gamp20@global:k init 1          // 20, 0 to 1
// text boxes     type | font | size | width | height | x | y

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gnum@global:k init 1            // Number of wavelets, 1 to 64
// initial values of sliders
// opcode  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gwave@global:i = ftgen(1, 0, 4096, 10, 1)
gaL@global:a init 0
gaR@global:a init 0
instr 1                         // wavelet generating instrument
  if gOnOff=0 then
  turnoff
  endif
  // GENERATE A TRIGGER IMPULSE (MOMENTARY '1' VALUE) IN kupdate IF ANY OF THE INPUT ARGUMENTS CHANGE
  update:k = changed(gamp1, gamp2, gamp3, gamp6, gamp5, gamp6, gamp7, gamp8, gamp9, gamp10, gamp11, gamp12, gamp13, gamp14, gamp15, gamp16, gamp17, gamp18, gamp19, gamp20)
  if update=1 then              // if a trigger impulse has been generated...
  reinit UPDATE                 // ...begin an intialisation pass from label 'update'
UPDATE:                         // label 'update'
  // create a new function table to be used by the audio oscilllator in instr 2
  gwave = ftgen(1, 0, 4096, 10, 1 - i(gamp1), 1 - i(gamp2), 1 - i(gamp3), 1 - i(gamp6), 1 - i(gamp5), 1 - i(gamp6), 1 - i(gamp7), 1 - i(gamp8), 1 - i(gamp9), 1 - i(gamp10), 1 - i(gamp11), 1 - i(gamp12), 1 - i(gamp13), 1 - i(gamp14), 1 - i(gamp15), 1 - i(gamp16), 1 - i(gamp17), 1 - i(gamp18), 1 - i(gamp19), 1 - i(gamp20))
  rireturn                      // return from reinitialisation pass
  endif
  rate:k = rspline:k(gFundMin, gFundMax, gFundRateMin, gFundRateMax) // rate of wavelet generation
  ktrigger:k = metro(rate)      // generate a stream of trigger impulses '1' values over a bed of zeroes
  oct:k = rspline:k(gFormMin, gFormMax, gFormRateMin, gFormRateMax) // PITCH OF THE WAVEFORM CONTAINED WITHIN THE WAVELET (IN oct FORMAT)
  FormOS:k = gauss:k(gFormDeReg)
  cps:k = cpsoct(oct + FormOS)  // CONVERT oct FORMAT VARIABLE TO A cps FORMAT VARIABLE
  amp:k = rspline:k(1 - gAmpModDep, 1, 0.05, 0.1) // amplitude of wavelet train defined by a random spline
  kpan:k = rspline:k(0.5 - gPanModDep, 0.5 + gPanModDep, 0.1, 0.2) // panning of wavelet train defined by a random spline
  kDelay:k = exprand:k(gFundDeReg - 0.001)
  // generate a wavelet:
  // p4    p5    p6
  schedkwhen ktrigger, 0, 0, 2, kDelay, 0.001, cps, amp, kpan // p3 is irrelevant as it will be defined in instr 2
endin

instr 2                         // wavelet sounding instrument
  cps:i = p4
  p3 = i(gnum) / cps            // note duration will be described as a precise number of complete cycles of the oscillator waveform
  a1:a = poscil:a(gOutGain * p5, cps, gwave)
  aL:a, aR:a pan2 a1, p6
  outs aL * 4.5, aR * 4.5
  gaL = gaL + aL * gRvbSnd
  gaR = gaR + aL * gRvbSnd
endin

instr 4                         // reverb
  RvbL:a, RvbR:a reverbsc gaL, gaR, gRvbTim, 5000
  outs RvbL * 4.5, RvbR * 4.5
  clear gaL, gaR
endin

instr 5                         // update de-regulate display box
endin
</CsInstruments>
<CsScore>
i 4 0 36  // REVERB
i 5 0 36  // UPDATE DE-REGULATE DISPLAY BOX
i 1 0 14
</CsScore>
</CsoundSynthesizer>
