<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-long-release-modern.csd: Extra Time after the Key
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // GEN10

instr 1                      // Complex ADSR w/MIDI events

  num:i = p4
  cps:i = cpsmidinn(p4)
  amp:i = 0.247 * p5 / 127
  vol:k init 0.787402        // controller 7, 0 to 1
  chor:k init 1              // controller 73, 1 to 4

  // [Complex Env]
  xtratim 1                  // extra-time, i.e. release dur
  krel:k init 0
  krel = release()           // outputs release-stage flag (0 or 1 values)

  if (krel > 0.5) kgoto rel  // if in release-stage goto release section
  mp1:k = linseg:k(0, 0.03, 1, 0.05, 1, 0.07, 0, 0.08, 0.5, 4, 1, 50, 1) // Attack/Sustain
  kmp:k = mp1 * amp
  kgoto done

  // [Release]

rel:
  mp2:k = linseg:k(1, 0.3, 0.2, 0.7, 0)
  kmp = mp1 * mp2 * amp

done:
  a1:a = oscili:a(kmp, cps, 1)
  a2:a = oscili:a(kmp, cps + chor, 1)
  mix:a = a1 + a2
  outs mix * vol, mix * vol

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
