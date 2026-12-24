<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-cross2-modern.csd: Cross Synthesis
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 1, "ahhc.aiff", 0, 4, 0)
Tab2@global:i = ftgen(2, 0, 128, 1, "eeec.aiff", 0, 4, 0)
Tab3@global:i = ftgen(3, 0, 2048, 20, 2)  // windowing function

// after example from Kevin Conder

instr 1                       // play audio file

  aout:a = soundin("fox.wav")
  outs aout * 0.67, aout * 0.67
endin

instr 2                       // cross-synthesize

  cps:i = p4
  ifn:i = p5                  // Use the "ahhc.aiff" sound and "eeec.aiff"
  in1:a = oscil:a(0.6, p4, ifn)
  in2:a = soundin("fox.wav")  // Use the "fox.wav" as modulator

  size:i = 4096
  overlap:i = 2
  win:i = 3
  bias:k init 1

  aout:a = cross2(in1, in2, size, overlap, win, bias)
  outs aout * 0.67, aout * 0.67
endin
</CsInstruments>
<CsScore>
// audio files

i 1 0 3

i 2 3 3 50  1  // "eeec.aiff"
i 2 + 3 50  2  // "ahhc.aiff"
i 2 + 3 100 1  // "eeec.aiff"
i 2 + 3 100 2  // "ahhc.aiff"
i 2 + 3 250 1  // "eeec.aiff"
i 2 + 3 250 2  // "ahhc.aiff"
i 2 + 3 20  1  // "eeec.aiff"
i 2 + 3 20  2  // "ahhc.aiff"
e
</CsScore>
</CsoundSynthesizer>
