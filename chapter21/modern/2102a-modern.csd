<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2102a-modern.csd: A Voice-Controlled Synthesizer
// Barry Vercoe. From The Csound Book, chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2102                                   // the voice plays a synthesizer
  voice:a = reson(diskin2:a("Hamlet.aif", 1), 0, 3000, 1)
  spec:w spectrum voice * 32768, 0.02, 6, 24, 12, 1, 3
  oct:k, amp:k specptrk spec, 1, 6, 8.9, 7, 10, 7, 0.7, 0, 3, 1
  freq:k = port(cpsoct(oct > 0 ? oct : 7), 0.02, 131)
  loud:k = k(follow2(voice, 0.01, 0.1))                        // how loud is the voice?
  saw:a = moogladder(vco2:a(1, freq), 300 + loud * 6000, 0.3)  // a sawtooth that sings along
  outall(saw * loud * 2 * (oct > 0 ? 1 : 0))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2102  0     24
</CsScore>
</CsoundSynthesizer>
