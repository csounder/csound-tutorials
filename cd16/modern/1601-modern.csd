<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1601-modern.csd: Binary Code and Gray Code
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1                          // counts, with one tone for each bit
  gray:i = p4                    // 0 = binary, 1 = Gray
  Bit:k[] init 4
  number:k = int(line:k(0, p3, 16))
  code:k = number
  if gray == 1 then
    code = number # int(number / 2)    // exclusive or
  endif
  n:k = 0
  while n < 4 do
    Bit[n] = int(code / 2 ^ n) % 2
    n = n + 1
  od
  a1:a = oscili:a(port:k(Bit[0], 0.01) * 0.12, 880, Sine)
  a2:a = oscili:a(port:k(Bit[1], 0.01) * 0.14, 660, Sine)
  a3:a = oscili:a(port:k(Bit[2], 0.01) * 0.16, 440, Sine)
  a4:a = oscili:a(port:k(Bit[3], 0.01) * 0.2, 220, Sine)
  outch 1, a1 * 0.3 + a2 * 0.7 + a3 * 0.4 + a4 * 0.6, 2, a1 * 0.7 + a2 * 0.3 + a3 * 0.6 + a4 * 0.4
endin
</CsInstruments>
<CsScore>
// BINARY: AT THE EIGHTH STEP ALL FOUR BITS CHANGE
//ins  strt  dur  gray
i 1    0     8    0

// GRAY: ONLY ONE BIT CHANGES AT A TIME
//ins  strt  dur  gray
i 1    8.5   8    1
</CsScore>
</CsoundSynthesizer>
