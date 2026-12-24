<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-ks-resonator-modern.csd: Karplus-Strong as a Room
// Phil Thomson. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  inL:a = diskin2:a("fox.wav", 1, 0, 1)          // the live input
  inR:a = inL
  inL = dcblock(inL)
  inR = dcblock(inR)

  // stereo sampling instrument with karplus-strong waveguide resonators
  // Phil Thomson (Jul 03)
  // Based on:
  // "Playing Samples + Resonator"
  // Barry Truax Nov/00
  dur:i = p3
  amp:i = p4
  resfrq:i = 261.6                               // iresfreq is the resonant frequency assigned to the left channel
  delt:i = (1 / resfrq) - 1 / (2 * sr) - 0.0002  // .00433411
  feed:i = p6
  resfrq2:i = 523.3                              // iresfreq is the resonant frequency assigned to the left channel
  idelb:i = (1 / resfrq2) - 1 / (2 * sr) - 0.0002 // iresfreq2 is the res freq for right channel
  feed2:i = p8
  cut:i = p9
  filt:a init 0                                  // This line initializes the afilt variable
  filt2:a init 0                                 // This line initializes the afilt2 variable
  aL:a = inL
  aR:a = inR
  sigL:a = aL * amp
  sigR:a = aR * amp
  asum:a = sigL + (filt * feed)                  // sum of asigL and afilt (filter output)
  sumR:a = sigR + (filt2 * feed2)
  del:a = delay(asum, delt)                      // delay time is the inverse of the required
  // fundamental freq (wavelength, proportional to time, is the inverse of frequency)
  adelb:a = delay(sumR, idelb)
  filt = tone(del, cut)                          // afilt is the delayed signal, passed
  // through a low-pass filter
  filt2 = tone(adelb, cut)
  outL:a = atone(filt, 30)                       // high-pass to attenuate DC offset
  outR:a = atone(filt2, 30)
  outs outL * 0.26, outR * 0.26

endin
</CsInstruments>
<CsScore>
i 1 0 30 1 220 0.999 440 0.99 4000
</CsScore>
</CsoundSynthesizer>
