<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-stereodelay-modern.csd: Stereo Delay with Cross-Feedback
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                  // Stereo delay with normal and cross-feedback
  setksmps 1

  levl:i = p4            // Output level
  idelay1:i = p5 / 1000  // L delay in ms
  idelay2:i = p6 / 1000  // R delay in ms
  ifdbk1:i = p7          // L feedback
  ifdbk2:i = p8          // R feedback
  fdbkx:i = p9           // X Feedback
  freq1:i = p10          // L cutoff
  freq2:i = p11          // R cutoff
  mix:i = p12            // Mix: 0=Dry 1=Delay
  afdbk1:a init 0
  afdbk2:a init 0

  ain:a = soundin("perotin.aif")

  in1:a = ain + afdbk1 * ifdbk1 + afdbk2 * fdbkx
  in2:a = ain + afdbk2 * ifdbk2 + afdbk1 * fdbkx
  adelay1:a = delay(in1, idelay1)
  adelay2:a = delay(in2, idelay2)
  adelay1 = butterlp(adelay1, freq1)
  adelay2 = butterlp(adelay2, freq2)
  afdbk1 = adelay1
  afdbk2 = adelay2
  out1:a = adelay1 * mix + ain * (1 - mix)
  out2:a = adelay2 * mix + ain * (1 - mix)
  outs1 out1 * levl
  outs2 out2 * levl

endin
</CsInstruments>
<CsScore>
// Delay in ms, Filt in Hz. Total feedback should be <1?

//  Strt Leng Levl DelyL DelyR FeedL FeedR XFeed FiltL FiltR Mix
i 1 0.00 8.00 1.00 500   400   0.40  0.40  0.40  2500  2500  0.50
e
</CsScore>
</CsoundSynthesizer>
