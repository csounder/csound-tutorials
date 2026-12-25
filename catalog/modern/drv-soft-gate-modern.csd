<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-soft-gate-modern.csd: A Gate That Breathes
// Eduardo Moguillansky. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode expgate, ak, akkjj
  a0:a, threshdb:k, kexp:k, att:i, rel:i xin
  att:i = att >= 0 ? att : 0.001
  rel:i = rel >= 0 ? rel : 0.002
  look:i = att * 1
  k0:k = threshdb - 30
  kx0:k = ampdb(k0)
  ky0:k = limit(ampdb(k0 - (threshdb - k0) * 2), 0, 1)
  ky1:k = ampdb(threshdb)
  kx1:k = ky1
  amp:k = rms(a0)
  gain2:k init 0
  if (amp < kx0) then
  kgain:k = 3.1622776601683795e-05      // -90 dB
  elseif (amp < kx1) then
  amp2:k = ky0 + (ky1 - ky0) * ((amp - kx0) / (kx1 - kx0))
  kgain = pow(amp2 / amp, kexp)
  else
  kgain = 1
  endif
  time:k = port(kgain > gain2 ? att : rel, 0.001)
  gain2 = portk(kgain, time)
  a0 *= interp(gain2)
  a0 = delay(a0, look)
  xout a0, gain2
endop

instr 1
  a0:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a1:a, kgain:k expgate a0, -30, 70

  outch 1, a1
endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
