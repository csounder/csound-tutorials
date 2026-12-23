<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2302-modern.csd: Three Microphone Responses
// Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                            // a sound circles around one microphone
  ia:i = p4                        // r = a * cos(angle) + b
  ib:i = p5
  angle:k = line:k(0, p3, 6.2832)  // counterclockwise from the front
  resp:k = ia * cos(angle) + ib
  pulse:k = phasor:k(8)
  sig:a = vco2(0.4 * (1 - pulse)^2, 330)
  outall sig * resp
endin
</CsInstruments>
<CsScore>
// OMNIDIRECTIONAL
//ins  strt  dur  a   b
i 1    0     4    0   1

// CARDIOID: SILENT BEHIND
//ins  strt  dur  a   b
i 1    4.5   4    .5  .5

// FIGURE OF EIGHT: SILENT AT BOTH SIDES
//ins  strt  dur  a   b
i 1    9     4    1   0
</CsScore>
</CsoundSynthesizer>
