<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-feedback-modern.csd: A Filter from Feedback
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 1024, -1)
Tab6@global:i = ftgen(6, 0, 1025, 7, 1, 128, .2, 128, .15, 256, .04, 256, .02, 257, .001)

// feedback filter orchestra by hans mikelson

// feedback filter 1
instr 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  itab:i = p6
  tabc:i = p7
  feedbk:i = p8

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)
  fco:k = linseg:k(500, 0.1 * dur, 5000, 0.4 * dur, 1000, 0.4 * dur, 500, 0.1 * dur, 500)

  sig:a = oscil:a(dclick, fqc, itab)
  filt:a = tone(sig, fco)

  fdbk:a = filt / 10                   // reduce original signal
  deli:a delayr 0.2                    // feed back delay
  del1:a = deltapi(1 / fco)
  filt2:a = butterbp(del1, fco, fco / 4) // filter the delayed signal
  amprms:k = rms(filt2)                // find RMS level
  ampn:k = amprms / 6                  // normalize RMS level 0-1.
  comp:k = tablei:k(ampn, tabc, 1, 0)  // look up compression value in table
  delayw fdbk + comp * feedbk * filt2  // add limited feedback
  aout:a = del1 * 10 * dclick * amp

  outs aout, aout

endin
</CsInstruments>
<CsScore>
// Compression Curve

// Sta Dur Amp Pitch Waveform Compr Feedbk

i 1 0 .15 .153 7.00 2 6 1.2
i 1 + .15 .153 7.05 . 6 0.8
i 1 . .15 .153 6.07 . 6 1.1
i 1 . .15 .153 7.10 . 6 1.0
i 1 . .15 .153 8.05 . 6 0.9
i 1 . .15 .153 7.07 . 6 1.0
i 1 . .15 .153 7.10 . 6 1.1
i 1 . .15 .153 7.10 . 6 1.0
i 1 . 1.2 .153 7.00 . 6 1.2
</CsScore>
</CsoundSynthesizer>
