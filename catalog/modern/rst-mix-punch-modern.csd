<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-punch-modern.csd: Punch and Tail
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Punch and Tail
// made for this library by Dr.B & Dr.C, December 2026
// Two ears listen to the same sound, and one of them is slow. When the quick one hears more than the slow one,
// something is beginning. When it hears less, something is dying away. Each moment gets a gain of its own.

opcode Ears(a1:a, a2:a):(k, k)  // a quick ear and a slow ear
  kpeak:k = max_k(max(abs(a1), abs(a2)), 1, 1)
  fast:k init 0
  slow:k init 0
  tail:k init 0
  fast = kpeak + (fast - kpeak) * exp(-ksmps / (sr * (kpeak > fast ? 0.001 : 0.03)))
  slow = kpeak + (slow - kpeak) * exp(-ksmps / (sr * (kpeak > slow ? 0.03 : 0.03)))
  tail = kpeak + (tail - kpeak) * exp(-ksmps / (sr * (kpeak > tail ? 0.001 : 0.4)))
  begin:k = max(0, dbamp((fast + 0.0001) / (slow + 0.0001)))
  end:k = max(0, dbamp((tail + 0.0001) / (fast + 0.0001)))
  xout begin, end
endop

instr 1
  punch:k init 0.6              // Punch, -1 to 1
  tail:k init -0.3              // Tail, -1 to 1
  kout:k init -2                // Output, -18 to 12
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  begin:k, end:k Ears aL, aR
  kgain:k = limit(begin * punch * 1.5 + end * tail, -18, 12)
  kgain = port(kgain, 0.002)
  again:a = interp(ampdb(kgain + kout))
  outs (tanh(aL * again)) * 0.89, (tanh(aR * again)) * 0.89
endin

instr 2                         // the same music without the effect, to compare
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  outs aL * 0.89, aR * 0.89
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
