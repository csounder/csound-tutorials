<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-50_09_1-modern.csd: Noise through a Filter
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// accci:     50_09_1.orc
// timbre:    noise
// synthesis: subtractive synthesis(50)
// continuous control of bw(09)
// variable cfq(1)
// source:    Dodge (1985)
// coded:     jpg 11/93

instr 1                                // *****************************************************************
  dur:i = p3
  amp:i = p4
  cfq:i = p5
  peakbw:i = p6
  ratebw:i = p7 * (1 / dur)

  kbw:k = oscil:k(1, ratebw, 1, 0.75)  // sinus at 270 degrees
  kbw = (kbw + 1) / 2                  // shift envelope to pos. dom.
  kbw = kbw * peakbw                   // scale it to peak deviation

  anoise:a = rand:a(amp)               // white noise
  a1:a = reson(anoise, cfq, kbw, 1)    // filter
  outs a1, a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 50_09_1.SCO
// coded: jpg 11/93

// GEN functions
// envelopes

// score

// bandwidth...... ; reson mode 1
//     start idur  iamp  icfq  ipeakbw iratebw             ; output amps
i 1 0 5 .244 5    4000 2  // 7186 sisch..
i 1 + 2 .    5000 100  3  // 1293 ring..
i 1 . . .    1000 500  10  // 3175 fast exh.
i 1 . . .    400  250  1  // 1868 slow blow
e
</CsScore>
</CsoundSynthesizer>
