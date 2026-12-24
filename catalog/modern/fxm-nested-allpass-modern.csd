<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-nested-allpass-modern.csd: Nested All-Pass Reverb
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// nestedap.orc

instr 5
  nsnd:i = p4
  // gasig     diskin insnd, 1
  // gasig in
  gsig@global:a = soundin("tintaal.aif")
endin

instr 10
  imax:i = 1
  del1:i = p4 / 1000
  gain1:i = p5
  del2:i = p6 / 1000
  gain2:i = p7
  del3:i = p8 / 1000
  gain3:i = p9
  del4:i = p10 / 1000
  gain4:i = p11
  del5:i = p12 / 1000
  gain5:i = p13
  del6:i = p14 / 1000
  gain6:i = p15

  fdbk:a init 0

  out1:a = nestedap(gsig + fdbk * 0.4, 3, imax, del1, gain1, del2, gain2, del3, gain3)

  out2:a = nestedap(out1, 2, imax, del4, gain4, del5, gain5)

  aout:a = nestedap(out2, 1, imax, del6, gain6)

  fdbk = butterlp(aout, 1000)

  outs gsig + (aout + out1) / 2, gsig - (aout + out1) / 2

  gsig = 0
endin

// nestedap.orc
</CsInstruments>
<CsScore>
// nestedap.sco

// Diskin
//  Sta Dur Soundin
i 5 0   20  "tintaal.aif"

// Reverb
//   St Dur Del1 Gn1 Del2 Gn2 Del3 Gn3 Del4 Gn4 Del5 Gn5 Del6 Gn6
i 10 0  20  97   .11 23   .07 43   .09 72   .2  53   .2  119  .3
e
// nestedap.sco
</CsScore>
</CsoundSynthesizer>
