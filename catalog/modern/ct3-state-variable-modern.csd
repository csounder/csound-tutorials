<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-state-variable-modern.csd: A State Variable Filter as an Opcode
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

opcode statevar(sig:a, kcf:k, res:k):(a, a, a, a)

  setksmps 1

  bpd:a init 0
  lpd:a init 0
  alp:a init 0
  ipi:i = 4.*taninv(1)

  kf:k = 2 * sin(ipi * kcf / (3 * sr))
  kq:k = 1 / res
  lim:k = ((2 - kf) / 2) * 0.33

  if kq < lim then
  kq = lim
  endif

  ahp:a = sig - kq * bpd - alp
  abp:a = ahp * kf + bpd
  alp = bpd * kf + lpd
  abr:a = alp + ahp
  bpd = abp
  lpd = alp

  ahp = sig - kq * bpd - alp
  abp = ahp * kf + bpd
  alp = bpd * kf + lpd
  abr = alp + ahp
  bpd = abp
  lpd = alp

  ahp = sig - kq * bpd - alp
  abp = ahp * kf + bpd
  alp = bpd * kf + lpd
  abr = alp + ahp
  bpd = abp
  lpd = alp

  xout ahp, alp, abp, abr

endop

instr 1
  env:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0)
  sig:a = buzz(16000 * env, 100, 100, 1)
  kf:k = expseg:k(100, p3 / 2, 2000, p3 / 2, 1000)
  ahp:a, alp:a, abp:a, abr:a statevar sig, kf, 5
  outs alp / 32768, ahp / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 6
</CsScore>
</CsoundSynthesizer>
