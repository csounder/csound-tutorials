<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-vmci-pvoc-modern.csd: VMCI: Speed and Pitch Apart
// Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1             // play one phrase at any speed and any pitch
  speed:k init 0.6  // Speed, 0 to 4
  trans:k init 1    // Transposition, 0.25 to 2
  off:k init 0      // Starting place (s), 0 to 2
  dur:i = filelen("fox.wav")
  kphs:k = phasor:k(speed / dur)
  time:k = wrap:k(kphs * dur + off, 0, dur)
  a1:a = pvoc(time, trans, "fox.pvx")
  outs a1 * 0.5, a1 * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
