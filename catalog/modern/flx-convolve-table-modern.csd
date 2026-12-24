<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-convolve-table-modern.csd: Convolution with a Table
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// impulse responses stored as mono GEN01 function tables
gStairwell@global:i = ftgen(1, 0, 131072, 1, "stairwell.wav", 0, 0, 0)
gDish@global:i = ftgen(2, 0, 131072, 1, "Dish.wav", 0, 0, 0)

gsig@global:a init 0

// reverse function table UDO
opcode tab_reverse(ifn:i):void
  TabLen:i = ftlen(ifn)
  TableBuffer:i = ftgentmp(0, 0, -TabLen, -2, 0)
  icount:i = 0
loop:
  val:i = table:i(TabLen - icount - 1, ifn)
  tablew val, icount, TableBuffer
  loop_lt icount, 1, TabLen, loop
  icount = 0
loop2:
  val = table:i(icount, TableBuffer)
  tablew val, icount, ifn
  loop_lt icount, 1, TabLen, loop2
endop

instr 3  // reverse the contents of a function table
  tab_reverse p4
endin

instr 1  // sound file player
  gsig = diskin:a(p4, 1, 0, 1)
endin

instr 2  // convolution reverb
  // buffer length
  plen:i = 1024
  // derive the length of the impulse response
  irlen:i = nsamp(p4)
  conv:a = ftconv:a(gsig, p4, plen, 0, irlen)
  // delay compensation. Add extra delay if reverse reverb is used.
  del:a = delay(gsig, (plen / sr) + ((irlen / sr) * p6))
  // create a dry/wet mix
  Mix:a = ntrpol:a(del, conv * 0.1, p5)
  outs Mix, Mix
  gsig = 0
endin
</CsInstruments>
<CsScore>
// instr 1. sound file player
// p4=input soundfile
// instr 2. convolution reverb
// p4=impulse response file
// p5=dry/wet mix (0 - 1)
// p6=reverse reverb switch (0=off,1=on)
// instr 3. reverse table contents
// p4=function table number

// 'stairwell' impulse response
i 1 0 8.5 "loop.wav"
i 2 0 10  1          0.3 0

// 'dish' impulse response
i 1 10 8.5 "loop.wav"
i 2 10 10  2          0.8 0

//reverse the impulse responses
i 3       20  0       1
i 3       20  0       2

// 'stairwell' impulse response (reversed)
i 1 21 8.5 "loop.wav"
i 2 21 10  1          0.5 1

// 'dish' impulse response (reversed)
i 1 31 8.5 "loop.wav"
i 2 31 10  2          0.5 1
</CsScore>
</CsoundSynthesizer>
