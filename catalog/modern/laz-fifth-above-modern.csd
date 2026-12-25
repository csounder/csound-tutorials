<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-fifth-above-modern.csd: A Harmony That Knows the Pitch
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ifn:i = ftgen(1, 0, 16385, 20, 2, 1)     // a Hanning window fades the two taps
opcode PitchShifter, a, akkip
  sig:a, kp:k, del:k, ifn:i, imax:i xin
  kfm:k = (kp - 1) / del
  md1:a = phasor:a(-kfm)
  md2:a = phasor:a(-kfm, 0.5)
  dmp:a delayr imax
  tp1:a = deltap3(md1 * del)
  tp2:a = deltap3(md2 * del)
  delayw sig
  xout tp1 * tablei:a(md1, ifn, 1) + tp2 * tablei:a(md2, ifn, 1)
endop

instr 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  kf:k, ka:k pitchamdf ain, 100, 600
  kf = kf < 100 ? 100 : (kf > 600 ? 600 : kf)
  del:k = 2 / kf
  del = port(del, 0.01, 0.1)
  sig:a = PitchShifter(ain, p4, del, 1)
  outall (sig + ain) * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0   5.5 1.5
i 1 5.5 5.5 1.25
i 1 11  5.5 .5
e
</CsScore>
</CsoundSynthesizer>
