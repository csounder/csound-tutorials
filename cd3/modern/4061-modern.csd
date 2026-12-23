<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4061-modern.csd: XTRATIM and RELEASE
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Three@global:i = ftgen(1, 0, 512, 10, 1, 1, 1)  // three equal partials

instr 4061                // complex MIDI envelope
  num:i = p4              // the key from the score, or...
  vel:i = p5
  midinoteonkey num, vel  // ...from a MIDI keyboard
  freq:i = cpsmidinn(num)
  amp:i = vel / 128 * 0.4
  xtratim 1               // extra time, that is, the duration of the release
  krel:k = release()      // 1 in the release, 0 before it
  if krel > 0.5 kgoto rel
  // attack-sustain section
  mp1:k = linseg:k(0, 0.03, 1, 0.05, 1, 0.07, 0, 0.08, 0.5, 4, 1, 50, 1)
  kmp:k = mp1 * amp
  kgoto done
  // release section
rel:
  mp2:k = linseg:k(1, 0.3, 0.2, 0.7, 0)
  kmp = mp1 * mp2 * amp   // it begins at the last value of the first envelope
done:
  a1:a = oscili:a(kmp, freq, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// THE RELEASE BEGINS AFTER .2, 1 AND 4 SECONDS
//ins   strt  dur  key  vel
i 4061  0     .2   48   100
i 4061  1.5   1    55   100
i 4061  4     4    60   100
</CsScore>
</CsoundSynthesizer>
