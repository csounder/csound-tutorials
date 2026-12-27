<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-ring-modulator-parker-modern.csd: A Ring of Diodes
// Steven Yi. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode ringmod(ain:a, carrier:a):a
  itab:i = chnget:i("ringmod.table")
  // table init
  if (itab == 0) then
  // generate table according to formula 2 in document
  tablen:i = 2^16
  itab = ftgen(0, 0, tablen, -2, 0)
  i_vb:i = 0.2
  i_vl:i = 0.4
  i_h:i = 0.1
  i_vl_vb_denom:i = ((2 * i_vl) - (2 * i_vb))
  i_vl_add:i = i_h * (((i_vl - i_vb)^2) / i_vl_vb_denom)
  i_h_vl:i = i_h * i_vl
  ndx:i = 0
  chnset itab, "ringmod.table"
  half:i = tablen / 2
  until (ndx >= tablen) do
  iv:i = (ndx - half) / half
  iv = abs(iv)
  if (iv <= i_vb) then
  tablew 0, ndx, itab, 0, 0, 2
  elseif (iv <= i_vl) then
  val:i = i_h * (((iv - i_vb)^2) / i_vl_vb_denom)
  tablew val, ndx, itab, 0, 0, 2
  else
  val = (i_h * iv) - i_h_vl + i_vl_add
  tablew val, ndx, itab, 0, 0, 2
  endif
  ndx += 1
  od
  endif
  // end table init
  in1:a = (ain * 0.5)
  car2:a = carrier + in1
  in2:a = carrier - in1
  sig1:a = table3:a(car2, itab, 1, 0.5)
  sig2:a = table3:a(-car2, itab, 1, 0.5)
  sig3:a = table3:a(in2, itab, 1, 0.5)
  sig4:a = table3:a(-in2, itab, 1, 0.5)
  siginv:a = -(sig3 + sig4)
  aout:a = sum:a(sig1, sig2, siginv)
  xout aout
endop

instr 1
  Freq:k init 180                        // Carrier frequency, 20 to 2000
  Level:k init 0.8                       // Carrier level, 0 to 1.5
  Drive:k init 2                         // Drive, 0.5 to 6
  Mix:k init 0.9                         // Mix, 0 to 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  car:a = poscil:a(Level, Freq)
  ring:a = ringmod(ain * Drive, car)
  aout:a = ain * (1 - Mix) + ring * Mix * 2
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
