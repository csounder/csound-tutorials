<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-pitch-follower-modern.csd: A Sine that Follows You
// Victor Lazzarini. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Example by Victor Lazzarini 2007

instr 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  kf:k, ka:k ptrack a1, 512             // pitch track with winsize=1024
  cps:k = port(kf, 0.01)                // smooth freq
  amp:k = port(ka, 0.01)                // smooth amp

  // drive an oscillator
  aout:a = oscili:a(ampdb(amp) * 0dbfs, cps, 1)

  outall aout
endin
</CsInstruments>
<CsScore>
// simple sine wave

i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
