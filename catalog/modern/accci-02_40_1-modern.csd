<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_40_1-modern.csd: Starship
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, 9, 1, 1, 0)  // sine
Tab35@global:i = ftgen(35, 0, 512, 7, .25, 30, .25, 110, .5, 60, .25, 10, .25, 60, .5, 20, .75, 222, .5)

// accci:        02_40_1.orc
// timbre:       machine-like, starship
// synthesis:    additive(02),
// continuous pitch control by LFO (40)
// source:       new
// coded:        jpg 9/93

instr 1                                 // *****************************************************************
  amp1:i = p4 / 6
  fq1:i = p5
  rate:i = 1 / p6
  off2:i = p7
  off3:i = p8
  off4:i = p9
  off5:i = p10
  off6:i = p11

  ae:a = oscili:a(fq1, rate, 35)        // pitch contour
  a6:a = oscili:a(amp1, ae, 11)
  a5:a = oscili:a(amp1, ae + off2, 11)
  a4:a = oscili:a(amp1, ae + off3, 11)  // 6 parallel oscillators
  a3:a = oscili:a(amp1, ae + off4, 11)  // with medium frequency
  a2:a = oscili:a(amp1, ae + off5, 11)  // offsets
  a1:a = oscili:a(amp1, ae + off6, 11)
  outall a1 + a2 + a3 + a4 + a5 + a6

endin
</CsInstruments>
<CsScore>
// ACCCI: 02_40_1.SCO
// coded: jpg 9/93

// GEN functions
// waveforms

// continuous pitch control function: LFO

// score

//                  pitch control     frequency offsets
//     idur iamp1   ifq1     irate    ioff2   ioff3   ioff4   ioff5    ioff6
i 1 0 20 .244 1000 20 4.5 9.4 23 39 84

e
</CsScore>
</CsoundSynthesizer>
