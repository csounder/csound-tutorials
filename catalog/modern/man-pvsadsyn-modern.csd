<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsadsyn-modern.csd: Resynthesis with Few Oscillators
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009
// (additions by Menno Knevel 2021)
opcode FileToPvsBuf(Sfile:S, ifftsize:i, ioverlap:i, iwinsize:i, iwinshape:i):(i, i, k)
  // ;writes an audio file at the first k-cycle to a fft-buffer (via pvsbuffer)
  ktimek:k = timeinstk()
  if ktimek == 1 then
  len:i = filelen(Sfile)
  cycles:k = len * kr                  // number of k-cycles to write the fft-buffer
  kcount:k init 0
loop:
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, ifftsize, ioverlap, iwinsize, iwinshape)
  buf:i, tim:k pvsbuffer fftin, len + (ifftsize / sr)
  loop_lt kcount, 1, cycles, loop
  xout buf, len, tim
  endif
endop

instr 1
  stretch:i = p4                       // time stretching factor
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                       // von-Hann window
  buffer:i, len:i, k0:k FileToPvsBuf "fox.wav", fftsize, overlap, winsize, winshape
  p3 = stretch * len                   // set p3 to the correct value
  tmpnt:k = linseg:k(0, p3, len)       // time pointer
  fread:f = pvsbufread(tmpnt, buffer)  // read the buffer
  aout:a = pvsadsyn(fread, 50, 1, p5)  // resynthesis of 50 bins, with offset p5
  aout *= 0.7                          // scale amplitude
  outs aout, aout
endin
</CsInstruments>
<CsScore>
//          stretch   offset
i 1 0  1 10 0
i 1 28 1 5  30
e
</CsScore>
</CsoundSynthesizer>
