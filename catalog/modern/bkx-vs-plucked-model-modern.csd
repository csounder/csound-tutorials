<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-plucked-model-modern.csd: Virtual Sound: A Reed Model
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab99@global:i = ftgen(99, 0, 4096, 7, 0, 3072, 1, 1024, 1)

instr 1

  adelay1:a init 0                // initializes the adelay1 variable
  a3:a init 0                     // and the a3 variable

  frq:i = cpspch(p5)              // pitch to Hz conversion
  idelay1:i = 1 / frq             // set the delay of the 1st delay line
  amp:i = ampdbfs(p4) * 10
  atk:i = p6                      // duration of the attack transient
  feed:i = p7                     // feedback factor
  maxemb:i = p8                   // max value for the embouchure
  cutoff:i = p9                   // cutoff freq for low-pass filter

  embofs:k = linseg:k(0, 0.1, maxemb, p3 - 0.1, 0) // pressure applied against embouchure
  mouthp:a = linseg:a(0, atk, 1, p3 - atk, 1, 0.001, 0) // air flow pressure
  avibr:a = oscil:a(0.05, 5, 1)   // oscillator for vibrato
  mouthp = mouthp + avibr
  a1:a = mouthp - a3 * feed
  adelay1 = delay(a1, idelay1)
  hp1:a = atone(adelay1, 50)      // four high-pass filters ...
  hp2:a = atone(hp1, 50)          // ...in series ...
  hp3:a = atone(hp2, 50)          // ...equivalent to a 4th order ...
  ahp:a = atone(hp3, 50)          // ...high-pass
  filt:a = tone(adelay1, cutoff)  // signal after reflection energy loss
  delay2:a = delay(filt, idelay1)
  a2:a = delay2 + mouthp + embofs
  k2:k = downsamp(a2)             // abs value converter works only at krate!
  // downsamp opcode discussed in section 17.2
  ktab:k = table:k(abs(k2), 99, 2)
  a3 = a2 * ktab
  env:k = linseg:k(1, p3 - 0.1, 1, 0.1, 0)
  aout:a = ahp * amp * env
  outall aout
endin
</CsInstruments>
<CsScore>
// phmod4.sco
// clarinet.sco:
// incipit of "Peter and the Wolf - The Cat" by Sergeij Sergey Prokofiev
t0 80
//      atk   feedback embouchure cutoff
i 1 0.   0.25 0 8.07 0.05 1. 0. 6000.
i 1 0.5  0.25 0 9    .    .  .  .
i 1 1.   1.   0 9.04 .    .  .  .
i 1 2.   0.25 0 9    .    .  .  .
i 1 2.5  0.25 0 8.07 .    .  .  .
i 1 3.   1.   0 8.06 .    .  .  .
i 1 4.   0.25 0 8.07 .    .  .  .
i 1 4.5  0.25 0 9    .    .  .  .
i 1 5.   0.25 0 9.04 .    .  .  .
i 1 5.5  0.25 0 9.07 .    .  .  .
i 1 6.   1.25 0 9.05 .    .  .  .
i 1 7.5  0.25 0 9.04 .    .  .  .
i 1 8.   0.25 0 9.07 .    .  .  .
i 1 8.5  0.25 0 9.05 .    .  .  .
i 1 9.   0.25 0 9.04 .    .  .  .
i 1 9.5  0.25 0 9.02 .    .  .  .
i 1 10.  0.25 0 9.05 .    .  .  .
i 1 10.5 0.25 0 9.04 .    .  .  .
i 1 11.  0.25 0 9.02 .    .  .  .
i 1 11.5 0.25 0 9    .    .  .  .
i 1 12.  0.25 0 9.04 .    .  .  .
i 1 12.5 0.25 0 9.02 .    .  .  .
i 1 13.  1.   0 8.11 .    .  .  .
i 1 14.  1.   0 9    .    .  .  .
e
</CsScore>
</CsoundSynthesizer>
