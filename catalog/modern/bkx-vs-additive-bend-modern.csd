<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-additive-bend-modern.csd: Virtual Sound: Harmonics Lose Their Way
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 10, 1)

instr 1

  k2hrm:k = expseg:k(200, p3 / 2, 234, p3 / 2, 200)
  k3hrm:k = expseg:k(300, p3 / 2, 333, p3 / 2, 300)
  k4hrm:k = expseg:k(400, p3 / 2, 376, p3 / 2, 400)
  k5hrm:k = expseg:k(500, p3 / 2, 527, p3 / 2, 500)
  k6hrm:k = expseg:k(600, p3 / 2, 609, p3 / 2, 600)
  k7hrm:k = expseg:k(700, p3 / 2, 715, p3 / 2, 700)
  k8hrm:k = expseg:k(800, p3 / 2, 853, p3 / 2, 800)

  fund:a = oscili:a(0.119, 100, 1)
  hrm2:a = oscili:a(0.119, k2hrm, 1)
  hrm3:a = oscili:a(0.119, k3hrm, 1)
  hrm4:a = oscili:a(0.119, k4hrm, 1)
  hrm5:a = oscili:a(0.119, k5hrm, 1)
  hrm6:a = oscili:a(0.119, k6hrm, 1)
  hrm7:a = oscili:a(0.119, k7hrm, 1)
  hrm8:a = oscili:a(0.119, k8hrm, 1)

  outall fund + hrm2 + hrm3 + hrm4 + hrm5 + hrm6 + hrm7 + hrm8
endin

instr 2
  k2hrm:k = expseg:k(200, p3 / 2, 220, p3 / 2, 200)
  k3hrm:k = expseg:k(300, p3 / 2, 320, p3 / 2, 300)
  k4hrm:k = expseg:k(400, p3 / 2, 420, p3 / 2, 400)
  k5hrm:k = expseg:k(500, p3 / 2, 520, p3 / 2, 500)
  k6hrm:k = expseg:k(600, p3 / 2, 620, p3 / 2, 600)
  k7hrm:k = expseg:k(700, p3 / 2, 720, p3 / 2, 700)
  k8hrm:k = expseg:k(800, p3 / 2, 820, p3 / 2, 800)

  fund:a = oscili:a(0.116, 100, 1)
  hrm2:a = oscili:a(0.058, k2hrm, 1)
  hrm3:a = oscili:a(0.058, k3hrm, 1)
  hrm4:a = oscili:a(0.058, k4hrm, 1)
  hrm5:a = oscili:a(0.058, k5hrm, 1)
  hrm6:a = oscili:a(0.058, k6hrm, 1)
  hrm7:a = oscili:a(0.058, k7hrm, 1)
  hrm8:a = oscili:a(0.058, k8hrm, 1)
  hrm2b:a = oscili:a(0.058, 200, 1)
  hrm3b:a = oscili:a(0.058, 300, 1)
  hrm4b:a = oscili:a(0.058, 400, 1)
  hrm5b:a = oscili:a(0.058, 500, 1)
  hrm6b:a = oscili:a(0.058, 600, 1)
  hrm7b:a = oscili:a(0.058, 700, 1)
  hrm8b:a = oscili:a(0.058, 800, 1)
  outall fund + hrm2 + hrm3 + hrm4 + hrm5 + hrm6 + hrm7 + hrm8 + hrm2b + hrm3b + hrm4b + hrm5b + hrm6b + hrm7b + hrm8b
endin

instr 3
  k2hrm:k = expseg:k(200, p3 / 4, 234, p3 / 4, 244, p3 / 4, 234, p3 / 4, 200)
  k3hrm:k = expseg:k(300, p3 / 4, 333, p3 / 4, 323, p3 / 4, 333, p3 / 4, 300)
  k4hrm:k = expseg:k(400, p3 / 4, 376, p3 / 4, 386, p3 / 4, 376, p3 / 4, 400)
  k5hrm:k = expseg:k(500, p3 / 4, 527, p3 / 4, 517, p3 / 4, 527, p3 / 4, 500)
  k6hrm:k = expseg:k(600, p3 / 4, 609, p3 / 4, 619, p3 / 4, 609, p3 / 4, 600)
  k7hrm:k = expseg:k(700, p3 / 4, 715, p3 / 4, 705, p3 / 4, 715, p3 / 4, 700)
  k8hrm:k = expseg:k(800, p3 / 4, 853, p3 / 4, 863, p3 / 4, 853, p3 / 4, 800)
  k2hrmb:k = expseg:k(200, p3 / 4, 234, p3 / 2, 234, p3 / 4, 200)
  k3hrmb:k = expseg:k(300, p3 / 4, 333, p3 / 2, 333, p3 / 4, 300)
  k4hrmb:k = expseg:k(400, p3 / 4, 376, p3 / 2, 376, p3 / 4, 400)
  k5hrmb:k = expseg:k(500, p3 / 4, 527, p3 / 2, 527, p3 / 4, 500)
  k6hrmb:k = expseg:k(600, p3 / 4, 609, p3 / 2, 609, p3 / 4, 600)
  k7hrmb:k = expseg:k(700, p3 / 4, 715, p3 / 2, 715, p3 / 4, 700)
  k8hrmb:k = expseg:k(800, p3 / 4, 853, p3 / 2, 853, p3 / 4, 800)

  fund:a = oscili:a(0.116, 100, 1)
  hrm2:a = oscili:a(0.058, k2hrm, 1)
  hrm3:a = oscili:a(0.058, k3hrm, 1)
  hrm4:a = oscili:a(0.058, k4hrm, 1)
  hrm5:a = oscili:a(0.058, k5hrm, 1)
  hrm6:a = oscili:a(0.058, k6hrm, 1)
  hrm7:a = oscili:a(0.058, k7hrm, 1)
  hrm8:a = oscili:a(0.058, k8hrm, 1)
  hrm2b:a = oscili:a(0.058, k2hrmb, 1)
  hrm3b:a = oscili:a(0.058, k3hrmb, 1)
  hrm4b:a = oscili:a(0.058, k4hrmb, 1)
  hrm5b:a = oscili:a(0.058, k5hrmb, 1)
  hrm6b:a = oscili:a(0.058, k6hrmb, 1)
  hrm7b:a = oscili:a(0.058, k7hrmb, 1)
  hrm8b:a = oscili:a(0.058, k8hrmb, 1)

  outall fund + hrm2 + hrm3 + hrm4 + hrm5 + hrm6 + hrm7 + hrm8 + hrm2b + hrm3b + hrm4b + hrm5b + hrm6b + hrm7b + hrm8b
endin

instr 4
  k2hrm:k = expseg:k(234, 1, 200, p3 - 1, 200)
  k3hrm:k = expseg:k(333, 1, 300, p3 - 1, 300)
  k4hrm:k = expseg:k(376, 1, 400, p3 - 1, 400)
  k5hrm:k = expseg:k(527, 1, 500, p3 - 1, 500)
  k6hrm:k = expseg:k(609, 1, 600, p3 - 1, 600)
  k7hrm:k = expseg:k(715, 1, 700, p3 - 1, 700)
  k8hrm:k = expseg:k(853, 1, 800, p3 - 1, 800)

  ampodd:k = linseg:k(0, 0.1, 0.122, 0.1, 0.061, 2, 0.061, 2, 0.214, p3 - 6.2, 0.0305, 2, 0)
  ampeven:k = linseg:k(0, 0.1, 0.122, 0.1, 0.061, 2, 0.061, 2, 0, p3 - 6.2, 0.183, 2, 0)

  fund:a = oscili:a(ampeven, 100, 1)
  af:a = oscili:a(ampodd, 100, 1)
  hrm2:a = oscili:a(ampeven, k2hrm, 1)
  hrm3:a = oscili:a(ampodd, k3hrm, 1)
  hrm4:a = oscili:a(ampeven, k4hrm, 1)
  hrm5:a = oscili:a(ampodd, k5hrm, 1)
  hrm6:a = oscili:a(ampeven, k6hrm, 1)
  hrm7:a = oscili:a(ampodd, k7hrm, 1)
  hrm8:a = oscili:a(ampeven, k8hrm, 1)

  outall fund + af + hrm2 + hrm3 + hrm4 + hrm5 + hrm6 + hrm7 + hrm8
endin
</CsInstruments>
<CsScore>
// additive4.sco
i 4 0 8
</CsScore>
</CsoundSynthesizer>
