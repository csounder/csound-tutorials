<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-pvs-saw-modern.csd: Voice Control
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5, .333333, .25)

instr 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  kscale:k = 1
  keepform:i = 0
  igain:i = 1
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                         // von-Hann window
  fftin:f = pvsanal(ain * 1.5, fftsize, overlap, winsize, winshape)
  kfr:k, amp:k pvspitch fftin, 0.01
  kfr = portk(kfr, 0.000005)
  amp = portk(amp, 0.00005)
  synth:a = oscil3:a(amp, kfr * kscale, 1)
  synth = tone(synth, 1000)
  a1:a = synth * 1.15                    // louder please
  outall a1 * 0.52
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
