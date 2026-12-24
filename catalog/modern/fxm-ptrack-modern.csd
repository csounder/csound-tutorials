<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-ptrack-modern.csd: Three Window Sizes for ptrack
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)           // the live input
  kf:k, ka:k ptrack a1, p4                       // pitch track with winsize=p5
  cps:k = port(kf, 0.01)                         // smooth freq
  amp:k = port(ka, 0.01)                         // smooth amp
  aout:a = poscil:a(ampdb(amp) * 0dbfs, cps, 1)  // drive an oscillator
  outall aout
endin
</CsInstruments>
<CsScore>
i 1 0  5 128
i 1 5  5 512
i 1 10 5 1024
</CsScore>
</CsoundSynthesizer>
