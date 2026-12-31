<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-panning-order-modern.csd: How Sharp Is a Panning?
// Martin Neukom. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 11, 1)

instr 1
  i2pi:i = 2 * 3.141592
  fi1:i = 0
  fi2:i = i2pi / 3
  fi3:i = 2 * i2pi / 3
  kp:k = line:k(1, p3, 10)
  kfi:k = line:k(0, p3, 2 * i2pi)
  pan1:k = (0.5 + 0.5 * cos(kfi - fi1))^kp
  kpan2:k = (0.5 + 0.5 * cos(kfi - fi2))^kp
  pan3:k = (0.5 + 0.5 * cos(kfi - fi3))^kp

  a1:a = rand:a(30000)

  outc ((a1 * pan1) / 32768)*0.211, ((a1 * kpan2) / 32768)*0.211, ((a1 * pan3) / 32768)*0.211

endin

instr 2
  i2pi:i = 6.2831853
  pi2:i = 1 / i2pi
  fi1:i = 0
  fi2:i = i2pi / 3
  fi3:i = 2 * i2pi / 3
  kp:k = line:k(1, p3, 10)
  kfi:k = line:k(0, p3, 2 * i2pi)
  pan1:k = table:k(pi2 * (kfi - fi1), 1, 1, 0, 1)
  kpan2:k = table:k(pi2 * (kfi - fi2), 1, 1, 0, 1)
  pan3:k = table:k(pi2 * (kfi - fi3), 1, 1, 0, 1)

  a1:a = rand:a(30000)

  outc ((a1 * pan1) / 32768)*0.211, ((a1 * kpan2) / 32768)*0.211, ((a1 * pan3) / 32768)*0.211

endin

instr 3
  i2pi:i = 6.2831853
  kfi:k = line:k(0, p3, i2pi)
  a1:a = (0.5 + 0.5 * cos(kfi))^3.5
  // out 32767*a1
endin
</CsInstruments>
<CsScore>
// f1 0 32768 1 "/Users/user/Desktop/pan_func_3.5.aif" 0 0 0

// i1 0 1
i 2 0 1
// i3 0 0.743039
</CsScore>
</CsoundSynthesizer>
