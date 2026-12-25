<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-six-operator-piano-modern.csd: Electric Piano, Six Operators
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Operator(afm:a, amp:k, kfc:k, att:i, dec:i, sus:i, rel:i):a
  afm /= (2 * 3.1415927)
  car:a = tablei:a(phasor:a(kfc) + afm, -1, 1, 0, 1) * amp
  xout car * mxadsr:a(att, dec, sus + 0.0001, rel)
endop

opcode Operator(amp:k, kfc:k, att:i, dec:i, sus:i, rel:i):a
  car:a = oscili(amp, kfc)
  xout car * mxadsr:a(att, dec, sus + 0.0001, rel)
endop

opcode Operator(amp:k, kfc:k, kfdb:k, att:i, dec:i, sus:i, rel:i):a
  setksmps 1
  afdb:a init 0
  afdb *= kfdb / (2 * 3.1415927)
  car:a = tablei:a(phasor:a(kfc) + afdb, -1, 1, 0, 1) * amp
  afdb = car * mxadsr:a(att, dec, sus + 0.0001, rel)
  xout afdb
endop

instr 1
  scl:i = p5 / 5000                                       // frequency scaling
  att:i = 0.005                                           // attack
  dec:i = 6                                               // decay
  rel:i = 0.1
  ia:i = p4
  ifr:i = p5
  a6:a = Operator(scl, ifr * 13.3, att, dec / 8, 0, rel)  // op6
  a5:a = Operator(scl + 0.3, ifr * 7, att, dec / 4, 0, rel) // op5
  a4:a = Operator(a5 + a6, ia * scl * 0.5, ifr * 5, att, dec / 2, 0, rel) // op4
  a3:a = Operator(ia * 4, ifr, att, dec, 0, rel)          // op3
  a2:a = Operator(a3, ia, ifr, att, dec, 0, rel)          // op2
  a1:a = Operator(ia * 0.1, 97, att, 0.01, 0, 0.01)       // op1
  outall ((a1 + a2 + a4) * 0.5) * 3.8
endin
</CsInstruments>
<CsScore>
i 1 0.00 3.8 0.12 130.81
i 1 0.00 3.8 0.12 196.0
i 1 0.00 3.8 0.12 329.63
i 1 0.00 3.8 0.12 493.88
i 1 1.90 1.9 0.12 587.33
i 1 2.90 0.9 0.12 493.88
i 1 4.00 3.8 0.12 174.61
i 1 4.00 3.8 0.12 220.0
i 1 4.00 3.8 0.12 329.63
i 1 4.00 3.8 0.12 392.0
i 1 5.90 1.9 0.12 523.25
i 1 6.90 0.9 0.12 440.0
i 1 8.00 5   0.12 98.0
i 1 8.00 5   0.12 174.61
i 1 8.00 5   0.12 246.94
i 1 8.00 5   0.12 329.63
i 1 9.50 3.5 0.12 440.0
e
</CsScore>
</CsoundSynthesizer>
