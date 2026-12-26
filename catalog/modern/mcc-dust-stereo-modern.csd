<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-dust-stereo-modern.csd: Dust
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  onoff:k init 1           // On
  if onoff == 0 goto SKIP  // if on/off switch is off jump to 'SKIP' label
  amp:k init 0.5           // Amplitude, 0 to 1
  freq:k init 500          // Frequency, 0.1 to 20000
  spread:k init 1          // Spread, 0 to 1
  sig:a = dust2:a(amp, freq) // GENERATE 'dust2' IMPULSES

  // tone variation
  ToneVar:k init 0         // Tone var, 0 to 1
  if (ToneVar > 0) then
  cfoct:k = random:k(14 - (ToneVar * 10), 14)
  sig = tonex(sig, cpsoct(cfoct), 1)
  endif

  kpan:k = random:k(0.5 - (spread * 0.5), 0.5 + (spread * 0.5))
  sigL:a, sigR:a pan2 sig, kpan

  porttime:k = linseg:k(0, 0.001, 0.05)

  // Lowpass Filter
  LPF:k = 20000            // Lowpass, 20 to 20000
  if LPF < 20000 then
  LPF = portk(LPF, porttime)
  sigL = clfilt(sigL, LPF, 0, 2)
  sigR = clfilt(sigR, LPF, 0, 2)
  endif

  // Highpass Filter
  HPF:k = 20               // Highpass, 20 to 20000
  if HPF > 20 then
  HPF = limit:k(HPF, 20, LPF)
  HPF = portk(HPF, porttime)
  sigL = clfilt(sigL, HPF, 1, 2)
  sigR = clfilt(sigR, HPF, 1, 2)
  endif

  outs sigL, sigR          // send audio signal to output
SKIP:                      // A label. Skip to here is on/off switch is off
endin
</CsInstruments>
<CsScore>
i 1 0 36  // instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>
