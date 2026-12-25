<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-grains-modern.csd: Virtual Sound: Clouds of Grain
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 19, 1, .5, 270, .5)

// grain2.orc

instr 1
  amp:i = p4     // amp
  ipitch:i = p5  // freq
  dens:i = p6    // density
  ampoff:i = p7  // p7=amp variation range
  frqoff:i = p8  // p8=freq variation range
  gdur:i = p9    // grain duration
  // stereo = p10  ;(1=left, 0=right, .5=center)
  gfn:i = 1      // igfn = grain envelope function
  wfn:i = 2      // iwfn = grain waveform function
  mgdur:i = 0.5  // imgdur = maximum grain duration
  a1:a = grain(amp, ipitch, dens, ampoff, frqoff, gdur, gfn, wfn, mgdur)
  outs (a1 * p10) / 11703, (a1 * (1 - p10)) / 11703
endin
</CsInstruments>
<CsScore>
// grain2.sco
//ins act dur amp   hz  dens ampoff frqoff dur st
i 1   0   5   10000 500 30   10000  200    .05 .5
</CsScore>
</CsoundSynthesizer>
