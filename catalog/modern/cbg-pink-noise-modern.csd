<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-pink-noise-modern.csd: Pink Noise in Three Recipes
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

instr 1
  onoff:k init 1                     // On
  if onoff == 0 goto SKIP            // if on/off switch is off jump to skip label
  method:k = 1                       // Method, 1 to 3: Gardner | Kellet | Kellet 2
  method = method - 1
  numbands:k init 20                 // Number of bands, 4 to 32
  amp:k init 0.5                     // Amplitude, 0 to 1
  trig:k = changed(method, numbands) // generate bang (a momentary '1') if any of the input variables change
  if trig == 1 then                  // if an i-rate variable has changed
  reinit UPDATE                      // begin a reinitialisation pass from label 'update'
  endif                              // end of conditional branch
UPDATE:                              // label called 'update'
  if method=0 then                   // if gardner method has been chosen...
  sigL:a = pinkish(a(amp), i(method), i(numbands)) // generate pink noise
  sigR:a = pinkish(a(amp), i(method), i(numbands)) // generate pink noise
  else                               // otherwise (i.e. 2nd or 3rd method has been chosen)
  anoise:a = unirand:a(2)            // white noise between zero and 2
  anoise = (anoise - 1)              // offset to range between -1 and 1
  sigL = pinkish(anoise, i(method))  // generate pink noise
  sigR = pinkish(anoise, i(method))  // generate pink noise
  sigL = sigL * amp                  // RESCALE AMPLITUDE WITH gkpinkamp
  sigR = sigR * amp                  // RESCALE AMPLITUDE WITH gkpinkamp
  endif                              // end of conditional
  rireturn                           // return from reinitialisation pass
  outs sigL, sigR                    // send audio signal to output
SKIP:                                // A label. Skip to here is on/off switch is off
endin
</CsInstruments>
<CsScore>
i 1 0 36  // instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>
