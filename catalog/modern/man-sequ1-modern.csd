<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sequ1-modern.csd: Sequ, Hardware Style
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // ; rhythm array - these steps values multiplied by tempo (ticks) in BPM
  irhythm:i[] = fillarray:i(1, 1.5, 0.5, 0.5, 0.5, 0.5, 1.5, 1)

  // ; instrument array - instrument number to render for each step
  inst0:i[] = fillarray:i(11, 12, 13, 14, 15, 16, 17, 18)
  inst1:i[] = fillarray:i(19, 20, 21, 22, 23, 24, 25, 26)

  // ; note array - here in cpsmidinn - esentially the 'p4' output from opcode
  // ;               can be any sequence of values
  inotes:i[] = fillarray:i(60, 61, 62, 63, 64, 65, 66, 67)

  // ; variable tempo
  speed:k = line:k(60, p3, 180)

  // ; rhythm, inst, notes, bpm, length, mode, verbose
  Seq0:k = sequ(irhythm, inst0, inotes, speed, 8)
  Seq1:k = sequ(irhythm, inst1, inotes, speed * 1.2, 8)
endin

instr 11, 12, 13, 14, 15, 16, 17, 18
  kl:k = linseg:k(0, p3 * 0.01, 1, p3 * 0.99, 0)
  a1:a = oscil:a(0.9, cpsmidinn(p4))
  outs1 a1 * kl
endin

instr 19, 20, 21, 22, 23, 24, 25, 26
  kl:k = linseg:k(0, p3 * 0.01, 1, p3 * 0.99, 0)
  a1:a = oscil:a(0.9, cpsmidinn(p4))
  outs2 a1 * kl
endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
