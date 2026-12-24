<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-fdn-gardner-modern.csd: Gardner's Large Room
// Hans Mikelson. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 65536, 10, 1, .1, .2, .4, .1, .5)

// Csound system for implementing reverbs based on nested all-pass filters
// similar to those used by William Gardner (MIT)
// Coded by Hans Mikelson 12/2/97-3/8/98

// 27. Large  Room Reverb with input control
zakinit 30, 30

instr 3
  amp:i = p4
  ioutch:i = p5
  ain:a = diskin2:a("fox.wav", 1, 0, 1)                   // the live input
  zaw ain, ioutch
  outall (ain * amp) * 0.54
endin

// Large Room Reverb
instr 27

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  decay:i = p6
  dense:i = p7
  dense2:i = p8
  preflt:i = p9
  hpfqc:i = p10
  lpfqc:i = p11
  ioutch:i = p12

  out91:a init 0
  del01:a init 0
  del11:a init 0
  del51:a init 0
  del52:a init 0
  del91:a init 0
  del92:a init 0
  del93:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // Initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, preflt)                        // Pre-Filter
  flt02:a = butterhp(0.5 * out91, hpfqc)                  // Feed-Back Filter
  flt03:a = butterlp(flt02, lpfqc)                        // Feed-Back Filter
  sum01:a = flt01 + 0.5 * dense2 * flt03                  // Initial Mix

  // All-Pass 1
  sub01:a = del01 - 0.3 * dense * sum01                   // Feedforward
  del01 = delay(sum01 + 0.3 * dense * sub01, 0.008 * decay) // Feedback

  // All-Pass 2
  sub11:a = del11 - 0.3 * dense * sub01                   // Feedforward
  del11 = delay(sub01 + 0.3 * dense * sub11, 0.012 * decay) // Feedback

  del21:a = delay(sub11, 0.004 * decay)                   // Delay 1
  del41:a = delay(del21, 0.017 * decay)                   // Delay 2

  // Single Nested All-Pass
  sum51:a = del52 - 0.25 * del51 * dense                  // Inner Feedforward
  out51:a = sum51 - 0.50 * del41 * dense                  // Outer Feedforward
  del51 = delay(del41 + 0.50 * out51 * dense, 0.025 * decay) // Outer Feedback
  del52 = delay(del51 + 0.25 * sum51 * dense, 0.062 * decay) // Inner Feedback

  del61:a = delay(out51, 0.031 * decay)                   // Delay 3
  del81:a = delay(del61, 0.003 * decay)                   // Delay 4

  // Double Nested All-Pass
  sum91:a = del92 - 0.25 * del91 * dense                  // First Inner Feedforward
  sum92:a = del93 - 0.25 * sum91 * dense                  // Second Inner Feedforward
  out91 = sum92 - 0.50 * del81 * dense                    // Outer Feedforward
  del91 = delay(del81 + 0.50 * out91 * dense, 0.120 * decay) // Outer Feedback
  del92 = delay(del91 + 0.25 * sum91 * dense, 0.076 * decay) // First Inner Feedback
  del93 = delay(sum91 + 0.25 * sum92 * dense, 0.030 * decay) // Second Inner Feedback

  aout:a = 0.8 * out91 + 0.8 * del61 + 1.5 * del21        // Combine outputs

  zaw aout * dclick, ioutch

endin

// Output For reverb
instr 90

  dur:i = p3
  igain:i = p4
  iinch:i = p5

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  ain:a = zar(iinch)
  outs (ain * dclik) * 0.54, (-ain * dclik) * 0.54        // Inverting one side makes the sound
endin                                                     // seem to come from all around you.

// This may cause some problems with certain
// surround sound systems

// Output For reverb
instr 91

  dur:i = p3
  igain:i = p4
  inch1:i = p5
  inch2:i = p6

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  outs (in1 * dclik) * 0.54, (in2 * dclik) * 0.54

endin

instr 99
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// Reverbs derived from those presented by Bill Gardner
// using nested all-pass filters.
// Coded by Hans Mikelson 1998

// 27. Large Room Reverb with controls

// Large Room Reverb
//  Sta Dur Amp OutCh
i 3 0.0 22  .5  1
//   Sta Dur Amp InCh Decay Densty1 Densty2 PreFilt HiPass LoPass OutCh
i 27 0.0 22  .5  1    1.50  .80     1.4     10000   5100   200    6
i 27 0.0 22  .5  1    1.52  .82     1.5     10100   5000   210    7

i 90 0 22 1 1
// Reverb Mixer
//   Sta Dur Amp InCh1 InCh2
i 91 0   22  1   6     7
// Clear Zak
//     Sta  Dur
i 99 22 1
</CsScore>
</CsoundSynthesizer>
