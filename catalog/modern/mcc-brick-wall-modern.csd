<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-brick-wall-modern.csd: Brick Wall Limiter
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2016)

instr 1
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  thresh:k = -24                // Threshold, -120 to 0
  smooth:k init 0.1             // Smoothing, 0.01 to 1
  thresh = ampdbfs(thresh)      // convert threshold to an amplitude value
  if changed(smooth) == 1 then  // if Smoothing slider is moved...
  reinit REINIT                 // ... force a reinitialisation
  endif
REINIT:                         // reinitialise from here
  rmsL:k = rms(aL, 1 / i(smooth)) // scan both channels
  rmsR:k = rms(aR, 1 / i(smooth)) // ...
  rireturn                      // return to performance pass from reinitialisation pass (if applicable)
  krms:k = max:k(rmsL, rmsR)    // but only used the highest rms

  kdelay:k init 0               // Delay s, 0 to 0.2
  if kdelay > 0 then            // if Delay value is anything above zero ...
  aL = vdelay(aL, kdelay * 1000, 200) // delay audio signals before limiting
  aR = vdelay(aR, kdelay * 1000, 200)
  endif

  if krms > thresh then         // if current RMS is above threshold; i.e. limiting required
  kfctr:k = thresh / krms       // derive less than '1' factor required to attenuate audio signal to limiting value
  afctr:a = interp(kfctr)       // smooth changes (and interpolate from k to a)
  L_L:a = aL * afctr            // apply scaling factor
  L_R:a = aR * afctr
  limiting:k = 1                // switch value used by GUI indicator (on)
  else
  L_L = aL                      // pass audio signals unchanged
  L_R = aR                      // ...
  limiting = 0                  // switch value used by GUI indicator (off)
  endif

  kgain:k = 0                   // Gain, -48 to 48
  kgain = ampdb(kgain)          // derive gain value as an amplitude factor
  L_L *= kgain                  // make up gain
  L_R *= kgain

  if metro(16) == 1 then        // peg rate if updates of limiting indicator (to save a bit of CPU)
  chnset limiting, "limiting"   // send value for limiting indicator
  endif

  outs L_L * 2.6, L_R * 2.6     // send limited audio signals to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
