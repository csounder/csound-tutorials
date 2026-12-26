<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lofi-modern.csd: Lofi
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Iain McCurdy, 2012
// http://iainmccurdy.org/csound.html

opcode LoFi(ain:a, bits:k, kfold:k):a
  // read in input arguments
  values:k = pow:k(2, bits)             // RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
  aout:a = (int((ain / 0dbfs) * values)) / values // bit depth reduce audio signal
  aout = fold(aout, kfold)              // apply sampling rate foldover
  xout aout                             // send audio back to caller instrument
endop

instr 1

  // cosmetic nonsense
  count0:i = 1                          // row loop
loop0:
  icount:i = 1                          // column loop
loop:
  Smsg:S = sprintf("bounds(%d, %d, 10, 10), colour(%d, %d, %d, 150)", (icount - 1) * 10, (count0 - 1) * 10, rnd(255), rnd(255), rnd(255))
  Schn:S = sprintf("boxes_ident%d", icount + ((count0 - 1) * 23))
  chnset Smsg, Schn
  loop_le icount, 1, 23, loop           // row loop
  loop_le count0, 1, 12, loop0          // column loop

  bits:k init 6                         // Bits, 1 to 16
  kfold:k = 6                           // Foldover, 1 to 1024
  level:k init 1                        // Level, 0 to 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a2:a = a1
  porttime:k = linseg:k(0, 0.001, 0.01)
  kfold = portk(kfold, porttime)
  a1 = LoFi(a1, bits * 0.6, kfold)
  a2 = LoFi(a2, bits * 0.6, kfold)
  a1 = a1 * level
  a2 = a2 * level
  outs a1 * 0.86, a2 * 0.86
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
