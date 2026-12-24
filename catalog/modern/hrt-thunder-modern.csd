<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-thunder-modern.csd: Thunder
// René Nyffenegger. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// by ReneÌ Nyffenegger
instr 1

  len:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)

  k_feedback:k init 0

  // FM C
  // kfrqC   = 15
  frqC:k = expseg:k(4.0, len, 1.0)
  ampC:k = 0.09
  C_Cin:k = expseg:k(9.0, len, 4.0)
  C_Min:k = 1.41
  C_Iin:k = expseg:k(40.0, len, 20.0)

  aCout:a = foscili(ampC + k_feedback * 3, frqC, C_Cin, C_Min, C_Iin, 1)
  kCout:k = downsamp(aCout)

  // FM M
  // kfrqM      expseg   1.4, ilen,  1.0
  frqM:k = 1
  ampM:k = expseg:k(9.0, len, 4.0)
  M_Cin:k = expseg:k(14.0, len, 7.0)
  M_Min:k = 1
  M_Iin:k = 10

  aMout:a = foscili(ampM + k_feedback * 5, frqM, M_Cin, M_Min, M_Iin, 1)
  kMout:k = downsamp(aMout)

  // FM I
  frqI:k = 750
  ampI:k = expseg:k(55.0, len, 15.0)
  I_Cin:k = 1
  I_Min:k = expseg:k(10.0, len, 7.0)
  // kI_Iin    expseg 14.0, ilen,  2.0
  I_Iin:k = 7 + k_feedback * 7

  aIout:a = foscili(ampI, frqI, I_Cin, I_Min, I_Iin, 1)
  kIout:k = downsamp(aIout)

  // FM out
  O_Cin:k = 1
  O_Min:k = 3
  O_Iin:k = 7

  fmout:a = foscili(1, frq, O_Cin + kCout, O_Min + kMout, O_Iin + kIout, 1)

  // afmout_  rezzy  afmout, 90 , 90
  // afmout   balance afmout_,afmout

  afmout_:a = butterbp(fmout, frq, frq / 10)
  fmoutf1:a = balance(afmout_, fmout)

  afmout_ = butterlp(fmout, frq)  // , ifrq/20
  fmoutf2:a = balance(afmout_, fmout)

  fmout = fmoutf2 - fmoutf1

  kfmout_:k = downsamp(fmout)
  k_feedback = kfmout_

  afmout_ = delay(fmout, 0.009)

  env:k = linseg:k(0, 0.02, amp, 0.5, amp * 0.5, len - 0.52, 0)
  outs (env * fmout) / 51200, (env * afmout_) / 51200

endin
</CsInstruments>
<CsScore>
i 1 0 9 75 3.05
i 1 3 7 85 3.07
</CsScore>
</CsoundSynthesizer>
