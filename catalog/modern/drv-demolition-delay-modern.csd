<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-demolition-delay-modern.csd: Demolition Delay
// Igor Vogels. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

instr 1

  // aIn, aIn      =         inch:a(1)
  aIn:a, In2:a diskin2 "808loop.wav", 1, 0, 1 // the live input
  aIn = aIn

  Time:k = 0.2                   // Delay: Time, 0.1 to 2
  PortTime:k = linseg:k(0, 0.01, 0.1)
  Time = portk(Time, PortTime)
  kFB:k init 0.8                 // Delay: Feedback, 0 to 1
  MaxTime:i = 4

  pre:k init 4                   // Drive: Pre-gain, 0.1 to 100
  post:k init 1                  // Drive: Post-gain, 0.1 to 1
  shap1:k init 0.3
  shap2:k init 0.3
  Dis:a = distort1(aIn, pre, post, shap1, shap2, 1)

  DisB:a = balance(Dis, aIn)

  InDel:a = vdelay(DisB, a(Time) * 1000, MaxTime * 1000)

  BufL:a delayr MaxTime
  TapL:a = deltapi(a(Time) * 2)  // n.b. delay time doubled
  delayw DisB + (TapL * kFB)

  BufR:a delayr MaxTime
  TapR:a = deltapi(a(Time) * 2)
  delayw InDel + (TapR * kFB)

  FXLevel:k init 1               // Delay: Fx level, 0 to 1

  outs (DisB + (TapL * FXLevel)) * 0.21, (DisB + (((TapR * ceil(kFB)) + InDel) * FXLevel)) * 0.21

  k1:k = rms(DisB + (TapL * FXLevel), 20)
  k2:k = rms(DisB + (((TapR * ceil(kFB)) + InDel) * FXLevel), 20)

endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
