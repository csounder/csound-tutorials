<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 601-modern.csd: Seven Bits, Fourteen Bits
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)  // sine wave
Curve@global:i = ftgen(2, 0, 17, -7, 0, 4, .5, 4, .25, 4, 1, 4, .75)  // a rough curve of 16 points

// the same steps as sources 3 and 4; ctl is the controller, from 0 to 127
opcode myMidic7(ctl:k, lo:i, hi:i, fn:o):k
  val:k = int(ctl)/127                    // normalized, from 0 to 1
  if fn > 0 then
    val = table:k(val, fn, 1)             // no interpolation
  endif
  xout val*(hi - lo) + lo                 // scales the output
endop

// the same steps as sources 7 and 8
opcode myMidic14(msb:k, lsb:k, lo:i, hi:i, fn:o):k
  val:k = (int(msb)*128 + int(lsb))/16383 // joins two controllers
  if fn > 0 then
    val = tablei:k(val, fn, 1)            // linear interpolation
  endif
  xout val*(hi - lo) + lo
endop

instr 601
  slider:k = linseg:k(0, p3*0.45, 1, p3*0.1, 1, p3*0.45, 0)  // the hand that moves the slider
  raw:k = slider*16383
  msb:k = int(raw/128)                    // most significant seven bits
  lsb:k = raw - msb*128                   // least significant seven bits
  if p4 == 7 then
    pitch:k = myMidic7(msb, 7, 11, p5)
  else
    pitch = myMidic14(msb, lsb, 7, 11, p5)
  endif
  env:k = linseg:k(0, 0.05, 0.3, p3 - 0.1, 0.3, 0.05, 0)
  outall oscili:a(env, cpsoct(pitch), 1)
endin
</CsInstruments>
<CsScore>
// THE SAME SLIDER, WITH 7 AND THEN WITH 14 BITS
//ins  strt  dur  bits  table
i 601  0     8    7     0
i 601  8.5   8    14    0

// THROUGH A SMALL TABLE, WITHOUT AND WITH INTERPOLATION
//ins  strt  dur  bits  table
i 601  17    4    7     2
i 601  21.5  4    14    2
</CsScore>
</CsoundSynthesizer>
