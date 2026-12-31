<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-white-noise-modern.csd: White Noise, Smoothed
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)
  onoff:k init 1             // On
  if onoff == 0 goto SKIP    // if on/off switch is off jump to skip label
  amp:k = 0.1                // Amplitude, 0 to 1
  amp = portk(amp, porttime)
  beta:k init 0              // Beta, -0.999 to 0.999
  sigL:a = noise(amp, beta)  // generate white noise
  sigR:a = noise(amp, beta)  // generate white noise
  outs (sigL * 11)*0.157, (sigR * 11)*0.157  // send audio signal to output
SKIP:                        // A label. Skip to here is on/off switch is off
endin
</CsInstruments>
<CsScore>
i 1 0 36  // instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>
