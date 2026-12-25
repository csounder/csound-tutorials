<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-string-darkness-modern.csd: Virtual Sound: The Simplest String
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// phmod1.orc

instr 1
  setksmps 1

  frq:i = cpspch(p5)
  amp:i = ampdbfs(p4)
  filt:a init 0                   // initializes the afilt variable
  feed:i = p6
  excdur:i = p8

  exc:a = linseg:a(1, excdur, 0, p3 - excdur, 0)
  // signal decays from 1 to 0 in iexcdur seconds
  // then remains zero for the remainder time

  asum:a = exc + filt * feed
  // sum of aexc and afilt (filter output),
  // feedback control is applied

  // feedback delay line
  del:a = delay(asum, 1 / frq)    // delay time is the inverse of the required
  // fundamental freq: the higher is the
  // frequency, and the shorter is the time it
  // takes for the wave to travel across the
  // string (delay time = period of
  // fundamental frequency)

  filt = tone(del, p7)            // afilt is the delayed signal, passed
  // through a low-pass (the low-pass
  // simulates energy dissipation)
  aout:a = atone(filt * amp, 30)  // high-pass to attenuate DC offset
  outall aout
endin
</CsInstruments>
<CsScore>
// phmod1.sco
// ins act dur dB pitch feed cutoff fr. iexcdur
i 1 0 3 -1.1 7 .995 500  .01
i 1 + 3 -1.1 7 .995 1000 .
i 1 + 3 -1.1 7 .995 2000 .
i 1 + 3 -1.1 7 .995 4000 .
i 1 + 3 -1.1 7 .995 8000 .
</CsScore>
</CsoundSynthesizer>
