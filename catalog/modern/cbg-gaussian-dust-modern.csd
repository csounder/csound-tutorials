<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-gaussian-dust-modern.csd: Gaussian Dust
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

instr 1
  onoff:k init 1     // On
  if onoff == 0 goto SKIP // if on/off switch is off jump to skip label
  amp:k init 0.5     // Amplitude, 0 to 1
  freq:k init 40     // Frequency, 0.1 to 500
  dev:k = 1          // Dev, 0 to 10
  porttime:k = linseg:k(0, 0.01, 0.1)
  dev = portk(dev, porttime)
  kmode:k = 2        // Mode, 1 to 2: Held | Reinit
  kmode = kmode - 1
  spread:k init 1    // Spread, 0 to 1
  trig:k = changed(kmode) // IF gkmode COUNTER IS CHANGED GENERATE A MOMENTARY '1' IMPULSE
  if trig == 1 then  // THEREFORE IF gkmode HAS BEEN CHANGED...
  reinit UPDATE      // begin a reinitialisation pass at label 'update'
  endif              // end of conditional branch
UPDATE:              // label 'update'. reinitialisation begins from here.
  sig:a = gausstrig:a(amp, freq, dev, i(kmode), 1) // generate gaussian triggers
  kpan:k = random:k(0.5 - (spread * 0.5), 0.5 + (spread * 0.5))
  sigL:a, sigR:a pan2 sig, kpan
  rireturn           // return from reinitialisation pass

  // tone variation
  ToneVar:k init 0   // Tone var, 0 to 1
  if (ToneVar > 0) then
  cfoct:k = random:k(14 - (ToneVar * 10), 14)
  sig = tonex(sig, cpsoct(cfoct), 1)
  endif

  kpan = random:k(0.5 - (spread * 0.5), 0.5 + (spread * 0.5))
  sigL, sigR pan2 sig, kpan

  porttime = linseg:k(0, 0.001, 0.05)

  LPF:k = 14         // Lowpass, 4 to 14
  LPF_pad:k init 0   // Lowpass pad
  HPF:k = 4          // Highpass, 4 to 14
  HPF_pad:k init 0   // Highpass pad

  if changed:k(LPF_pad) == 1 then
  chnset scale:k(LPF_pad, 14, 4), "LPF"
  elseif changed:k(HPF_pad) == 1 then
  chnset scale:k(HPF_pad, 14, 4), "HPF"
  endif

  // Lowpass Filter
  if LPF < 14 then
  LPF = portk(LPF, porttime)
  sigL = clfilt(sigL, cpsoct(LPF), 0, 2)
  sigR = clfilt(sigR, cpsoct(LPF), 0, 2)
  endif

  // Highpass Filter
  if HPF > 4 then
  HPF = limit:k(HPF, 4, LPF)
  HPF = portk(HPF, porttime)
  sigL = clfilt(sigL, cpsoct(HPF), 1, 2)
  sigR = clfilt(sigR, cpsoct(HPF), 1, 2)
  endif

  outs sigL, sigR    // send audio signal to output
SKIP:                // A label. Skip to here is on/off switch is off
endin
</CsInstruments>
<CsScore>
i 1 0 24
e 25
</CsScore>
</CsoundSynthesizer>
