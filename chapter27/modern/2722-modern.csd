<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2722-modern.csd: A Gong Controls a String
// Magdalena Klapper. From The Csound Book, chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2722                                   // lpread mapper
  residue:k, rms:k, error:k, pitch:k lpread line:k(0, p3, p3), "gong1_1.lpc"
  if (p5 == 1) then                          // the pitch of the gong bends the string
    string:a = pluck(10000, 300 + 0.1 * pitch, 200, 0, 1)
  elseif (p5 == 2) then                      // its loudness shapes the string
    string = pluck(rms, 300, 200, 0, 1)
  elseif (p5 == 3) then                      // both
    string = pluck(rms, 300 + 0.1 * pitch, 200, 0, 1)
  else                                       // two strings, one for the pitch and one for the error
    string = pluck(rms, 300 + 0.1 * pitch, 200, 0, 1) + pluck(rms, 300 + 50 * error, 200, 0, 1)
  endif
  outall(string * p4 / 32768)
endin
</CsInstruments>
<CsScore>
// METHOD 1: THE PITCH OF THE GONG (2722)
//ins   strt  dur  gain  method
i 2722  0     3    2.6   1

// METHOD 2: THE LOUDNESS OF THE GONG (2723)
//ins   strt  dur  gain  method
i 2722  3.4   5.4  3.1   2

// METHOD 3: BOTH (2724)
//ins   strt  dur  gain  method
i 2722  9.2   3    3.2   3

// METHOD 4: TWO STRINGS (2725)
//ins   strt  dur  gain  method
i 2722  12.6  3    1.8   4
</CsScore>
</CsoundSynthesizer>
