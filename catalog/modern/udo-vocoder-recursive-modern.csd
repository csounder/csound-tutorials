<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-vocoder-recursive-modern.csd: Vocoder in Twenty-Four Copies
// Victor Lazzarini. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Vocoder, a, aakkkpp
  as1:a, as2:a, min0:k, max0:k, kq:k, ibnd:i, cnt:i xin
  kmin:k = min0
  kmax:k = max0
  if kmax < kmin then
  tmp:k = kmin
  kmin = kmax
  kmax = tmp
  endif
  if kmin == 0 then
  kmin = 1
  endif
  if (cnt >= ibnd) goto bank
  abnd:a = Vocoder(as1, as2, kmin, kmax, kq, ibnd, cnt + 1)
bank:
  freq:k = kmin * (kmax / kmin)^((cnt - 1) / (ibnd - 1))
  kbw:k = freq / kq
  an:a = butterbp(as2, freq, kbw)
  an = butterbp(an, freq, kbw)
  as:a = butterbp(as1, freq, kbw)
  as = butterbp(as, freq, kbw)
  ao:a = balance(as, an)
  mix:a = ao + abnd
  xout mix
endop

instr 1
  Low:k init 150                         // Lowest band, 50 to 500
  High:k init 7000                       // Highest band, 2000 to 12000
  kQ:k init 12                           // Sharpness, 2 to 40
  kPitch:k init 98                       // Pitch of the synthesizer, 50 to 440
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  car:a = vco2(0.3, kPitch)
  car2:a = vco2(0.3, kPitch * 1.5)
  aout:a = Vocoder(car + car2, ain, Low, High, kQ, 24)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
