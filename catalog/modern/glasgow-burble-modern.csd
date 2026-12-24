<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-burble-modern.csd: Burble
// Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: mark newton
// instrument: burble.orc
instr 1

  k1:k init 1                                         // set initial values for the cells
  k2:k init 0
  k3:k init 1
  k4:k init 1
  k5:k init 1
  k6:k init 0
  k7:k init 0
  k8:k init 1

  k1 = 1 - sqrt(abs(k8 + k2 - 1))                     // derive next values for the cells
  k2 = 1 - sqrt(abs(k1 + k3 - 1))                     // at the k-rate
  k3 = 1 - sqrt(abs(k2 + k4 - 1))
  k4 = 1 - sqrt(abs(k3 + k5 - 1))
  k5 = 1 - sqrt(abs(k4 + k6 - 1))
  k6 = 1 - sqrt(abs(k5 + k7 - 1))
  k7 = 1 - sqrt(abs(k6 + k8 - 1))
  k8 = 1 - sqrt(abs(k7 + k1 - 1))

  aa:a = foscil(1.27 * k1, 440 * (k2 + k3 + k4), 1, 0.5 * (k1 + k2 + k3), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)
  ab:a = foscil(0.952 * k2, 440 * (k3 + k4 + k5), 1, 0.6 * (k2 + k3 + k4), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)
  ac:a = foscil(1.11 * k3, 440 * (k4 + k5 + k6), 1, 0.7 * (k3 + k4 + k5), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)
  ad:a = foscil(1.43 * k4, 440 * (k5 + k6 + k7), 1, 0.8 * (k4 + k5 + k6), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)
  ae:a = foscil(1.02 * k5, 440 * (k6 + k7 + k8), 1, 0.9 * (k5 + k6 + k7), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)
  af:a = foscil(1.05 * k6, 440 * (k7 + k8 + k1), 1, 1.0 * (k6 + k7 + k8), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)
  ag:a = foscil(1.17 * k7, 440 * (k8 + k1 + k2), 1, 1.1 * (k7 + k8 + k1), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)
  ah:a = foscil(1.19 * k8, 440 * (k1 + k2 + k3), 1, 1.2 * (k8 + k1 + k2), (k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 + 0.1) / 8, 1)

  outall (aa + ab + ac + ad + ae + af + ag + ah) / 8  // output sum of all foscil generators

endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: MARK NEWTON
// SCORE FOR: BURBLE.ORC
i 1 0 6
e
</CsScore>
</CsoundSynthesizer>
