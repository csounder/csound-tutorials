<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-burst-string-modern.csd: A Burst of Noise in a Delay
// Garth Molyneux. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, 0.001, 512, 1, 1, 1)

instr 1
  ipitch:i = cpspch(p5)
  dlt:i = 1 / ipitch
  arnd:a = rand:a(p4)
  pop:a = envlpx:a(arnd, 0.002, 0.005, 0.002, 2, 1, 0.01)
  sig:a init 0
  adelay:a = delay((pop + sig), dlt)
  filter:a = reson(adelay, ipitch, (ipitch * 0.1), 1)
  bal:a = balance(filter, arnd)
  sig = envlpx:a(bal, 0.03, p3, 0.1, 2, 0.15, 0.01)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0 5 .317 8.00e
</CsScore>
</CsoundSynthesizer>
