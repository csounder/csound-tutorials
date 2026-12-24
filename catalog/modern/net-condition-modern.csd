<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-condition-modern.csd: Light or Dark
// King. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 10, 5, 9, 5, 8, 4, 7, 3, 7, 2, 6, 3, 3, 1, 1)

instr 1

  if p4 == 0 kgoto dark

light:
  anoise:a = rand:a(10000)
  a1:a = reson(anoise, 1760, 4)
  a2:a = reson(anoise, 880, 40)

  goto contin

dark:
  anoise = rand:a(10000)
  a2 = reson(anoise, 55, 0.04)

  goto contin

contin:
  rimp:k = line:k(0.43, p3, 0)
  amp:a = oscil:a(rimp, 440, 1)
  left:a = balance(a1, amp)
  right:a = balance(a2, amp)
  outs left, right
endin
</CsInstruments>
<CsScore>
t 0 60

i 1 0 2 1
i 1 2 2 0
i 1 4 2 1
i 1 6 2 0
</CsScore>
</CsoundSynthesizer>
